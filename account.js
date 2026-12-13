const crypto = require('crypto');

async function redisCmd(cmd) {
  const url = process.env.KV_REST_API_URL || process.env.UPSTASH_REDIS_REST_URL;
  const token = process.env.KV_REST_API_TOKEN || process.env.UPSTASH_REDIS_REST_TOKEN;
  if (!url || !token) throw new Error('Redis not configured');
  const r = await fetch(url, {
    method: 'POST',
    headers: { 'Authorization': 'Bearer ' + token, 'Content-Type': 'application/json' },
    body: JSON.stringify(cmd)
  });
  const d = await r.json();
  if (d.error) throw new Error(d.error);
  return d.result;
}

function hashPassword(pw, salt) {
  return crypto.scryptSync(pw, salt, 64).toString('hex');
}

function escapeHtml(str) {
  return String(str || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

async function sendWelcomeEmail(toEmail, name) {
  const key = process.env.RESEND_API_KEY;
  if (!key) return { sent: false, reason: 'RESEND_API_KEY not configured' };
  const fromAddr = process.env.APP_FROM_EMAIL || 'Coptic Hymns <onboarding@resend.dev>';
  const safeName = escapeHtml(name || 'Cantor');
  try {
    const r = await fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: { 'Authorization': 'Bearer ' + key, 'Content-Type': 'application/json' },
      body: JSON.stringify({
        from: fromAddr,
        to: [toEmail],
        subject: 'Welcome to Coptic Hymns! ✝️',
        html: `
          <div style="font-family:Georgia,serif;max-width:560px;margin:0 auto;padding:28px;background:#FAF6EE;color:#1C1917;border-radius:14px;border:1px solid #E5DEC9;">
            <h2 style="color:#7C1D26;margin-top:0;">Welcome, ${safeName}!</h2>
            <p>Your <strong>Coptic Hymns</strong> account is all set.</p>
            <p>Here is what you can do right away:</p>
            <ul style="line-height:1.6;">
              <li>Browse all 7 Moalemeen folders across Deacon Responses, Liturgy (St. Basil, St. Gregory, St. Cyril, Raising of Incense), Tasbeha, Kiahk Psalmody, Feasts, and Fasts</li>
              <li>Import reference audio recordings and Hazzat PDFs (Hazzat.com &amp; Bola Mounir Hazzats)</li>
              <li>Record yourself chanting to lock in every hymn and save your takes</li>
              <li>Get AI feedback on your recordings and ask the AI Hymn Tutor whenever you are stuck on a part</li>
            </ul>
            <p style="color:#6B5E53;font-size:13px;margin-top:24px;">God bless your service and learning.</p>
          </div>
        `
      })
    });
    if (!r.ok) {
      const errBody = await r.text().catch(() => '');
      return { sent: false, reason: errBody || 'Email provider error' };
    }
    return { sent: true };
  } catch (e) {
    return { sent: false, reason: e.message };
  }
}

module.exports = async function handler(req, res) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
  if (req.method === 'OPTIONS') return res.status(200).end();
  if (req.method !== 'POST') return res.status(405).json({ error: 'Method not allowed' });

  try {
    const body = typeof req.body === 'string' ? JSON.parse(req.body || '{}') : (req.body || {});
    const action = body.action;
    const email = String(body.email || '').trim().toLowerCase();
    const password = String(body.password || '');
    const name = String(body.name || '').trim();
    if (!email || !email.includes('@')) return res.status(400).json({ error: 'A valid email is required.' });

    const userKey = 'hymns:user:' + email;

    if (action === 'signup') {
      if (password.length < 6) return res.status(400).json({ error: 'Password must be at least 6 characters.' });
      const existing = await redisCmd(['GET', userKey]);
      if (existing) return res.status(409).json({ error: 'Account already exists. Please sign in.' });
      const salt = crypto.randomBytes(16).toString('hex');
      const token = crypto.randomBytes(24).toString('hex');
      const user = {
        email,
        name: name || email.split('@')[0],
        salt,
        hash: hashPassword(password, salt),
        token,
        data: { customHymns: '[]', masteredIds: '[]', takesMeta: '[]' },
        createdAt: new Date().toISOString()
      };
      await redisCmd(['SET', userKey, JSON.stringify(user)]);
      const mail = await sendWelcomeEmail(email, user.name);
      return res.status(200).json({
        ok: true,
        token,
        email,
        name: user.name,
        welcomeEmailSent: mail.sent,
        welcomeEmailReason: mail.reason || null
      });
    }

    const raw = await redisCmd(['GET', userKey]);
    if (!raw) return res.status(401).json({ error: 'Account not found.' });
    const user = JSON.parse(raw);

    if (action === 'signin') {
      if (hashPassword(password, user.salt) !== user.hash) {
        return res.status(401).json({ error: 'Incorrect password.' });
      }
      const token = crypto.randomBytes(24).toString('hex');
      user.token = token;
      await redisCmd(['SET', userKey, JSON.stringify(user)]);
      return res.status(200).json({ ok: true, token, email, name: user.name, data: user.data || {} });
    }

    if (body.token !== user.token) return res.status(401).json({ error: 'Session expired. Please sign in again.' });

    if (action === 'sync_push') {
      user.data = body.data || {};
      await redisCmd(['SET', userKey, JSON.stringify(user)]);
      return res.status(200).json({ ok: true });
    }

    if (action === 'sync_pull') {
      return res.status(200).json({ ok: true, data: user.data || {} });
    }

    if (action === 'delete_account') {
      await redisCmd(['DEL', userKey]);
      return res.status(200).json({ ok: true });
    }

    return res.status(400).json({ error: 'Unknown action' });
  } catch (e) {
    return res.status(500).json({ error: e.message || 'Server error' });
  }
};
