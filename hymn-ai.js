module.exports = async function handler(req, res) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');
  if (req.method === 'OPTIONS') return res.status(200).end();
  if (req.method !== 'POST') return res.status(405).json({ error: 'Method not allowed' });

  try {
    const body = typeof req.body === 'string' ? JSON.parse(req.body || '{}') : (req.body || {});
    const action = body.action || 'chat';
    const hymnTitle = String(body.hymnTitle || 'Coptic Hymn').trim();
    const moalem = String(body.moalem || '').trim();
    const sectionPath = String(body.sectionPath || '').trim();
    const lyrics = String(body.lyrics || '').trim();
    const hazzatNotes = String(body.hazzatNotes || '').trim();

    if (action === 'evaluate_audio') {
      const audioBase64 = String(body.audioBase64 || '');
      const mimeType = String(body.mimeType || 'audio/mp4');
      if (!audioBase64) return res.status(400).json({ error: 'No audio recording provided.' });
      if (!process.env.GEMINI_API_KEY) return res.status(500).json({ error: 'GEMINI_API_KEY not configured.' });

      const prompt = `You are an expert Coptic Orthodox hymnology teacher (Moalem).
The student just recorded themselves chanting: "${hymnTitle}"
Reference Moalem: ${moalem || 'Traditional'}
${sectionPath ? 'Liturgical Section: ' + sectionPath + '\n' : ''}${lyrics ? 'Hymn Lyrics / Text:\n' + lyrics + '\n' : ''}${hazzatNotes ? 'Hazzat / Tune Notes:\n' + hazzatNotes + '\n' : ''}
Listen carefully to their recording and give warm, specific, actionable feedback with these 4 concise sections:
1. **Strengths**: What they chanted well (tone, steadiness, clarity, breathing).
2. **Pronunciation (Bohairic Coptic / English / Arabic)**: Any specific words, syllables, or vowels to adjust.
3. **Tune & Hazzat (Melisma / Pitch / Timing)**: Where pitch drifted, rushed, or missed a turn, and how to correct it.
4. **30-Second Practice Drill**: One concrete drill to lock this hymn in.`;

      const gm = await fetch(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=' +
          encodeURIComponent(process.env.GEMINI_API_KEY),
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            contents: [
              {
                parts: [
                  { text: prompt },
                  { inline_data: { mime_type: mimeType, data: audioBase64 } }
                ]
              }
            ]
          })
        }
      );
      const gd = await gm.json();
      if (!gm.ok) return res.status(502).json({ error: (gd.error && gd.error.message) || 'Audio evaluation failed.' });
      const feedback = ((gd.candidates && gd.candidates[0] && gd.candidates[0].content && gd.candidates[0].content.parts) || [])
        .map(p => p.text || '')
        .join('')
        .trim();
      return res.status(200).json({ ok: true, feedback });
    }

    // action === 'chat' (supports multi-turn history)
    const question = String(body.question || '').trim();
    const history = Array.isArray(body.history) ? body.history.slice(-10) : [];
    if (!question) return res.status(400).json({ error: 'Please enter a question.' });

    const sys = `You are a knowledgeable, warm Coptic Orthodox Hymnology & Liturgical AI Tutor.
Help the student understand Bohairic Coptic pronunciation, word-by-word meaning, liturgical context (when and why the hymn is chanted), musical mode/tune (Annual, Kiahk, Joyous, Sad, Sha'anini), and how to sing tricky hazzat (melismas) step by step.
Current Hymn: ${hymnTitle}
Reference Moalem: ${moalem || 'General'}
${sectionPath ? 'Liturgical Section: ' + sectionPath + '\n' : ''}${lyrics ? 'Lyrics:\n' + lyrics + '\n' : ''}${hazzatNotes ? 'Hazzat Notes:\n' + hazzatNotes : ''}`;

    let reply = '';
    if (process.env.GROQ_API_KEY) {
      try {
        const groqMessages = [{ role: 'system', content: sys }];
        for (const msg of history) {
          if (msg && (msg.role === 'user' || msg.role === 'assistant') && msg.content) {
            groqMessages.push({ role: msg.role, content: String(msg.content) });
          }
        }
        groqMessages.push({ role: 'user', content: question });

        const gr = await fetch('https://api.groq.com/openai/v1/chat/completions', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ' + process.env.GROQ_API_KEY
          },
          body: JSON.stringify({
            model: 'openai/gpt-oss-20b',
            temperature: 0.4,
            messages: groqMessages
          })
        });
        if (gr.ok) {
          const gd = await gr.json();
          reply = ((gd.choices && gd.choices[0] && gd.choices[0].message && gd.choices[0].message.content) || '').trim();
        }
      } catch (_) {}
    }

    if (!reply && process.env.GEMINI_API_KEY) {
      const contents = [];
      for (const msg of history) {
        if (msg && msg.content) {
          contents.push({
            role: msg.role === 'assistant' ? 'model' : 'user',
            parts: [{ text: String(msg.content) }]
          });
        }
      }
      contents.push({ role: 'user', parts: [{ text: question }] });

      const gm = await fetch(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=' +
          encodeURIComponent(process.env.GEMINI_API_KEY),
        {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            system_instruction: { parts: [{ text: sys }] },
            contents
          })
        }
      );
      const gd = await gm.json();
      reply = ((gd.candidates && gd.candidates[0] && gd.candidates[0].content && gd.candidates[0].content.parts) || [])
        .map(p => p.text || '')
        .join('')
        .trim();
    }

    if (!reply) return res.status(502).json({ error: 'AI Coach unavailable. Check GEMINI_API_KEY or GROQ_API_KEY.' });
    return res.status(200).json({ ok: true, reply });
  } catch (e) {
    return res.status(500).json({ error: e.message || 'Server error' });
  }
};
