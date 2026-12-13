# Opening Coptic Hymns in Xcode

1. Open **Xcode** → **File → New → Project → iOS (or Multiplatform) → App**.
2. Name it `CopticHymns`, choose **SwiftUI** interface and **Swift** language.
3. Delete Xcode's default `ContentView.swift` and `CopticHymnsApp.swift`.
4. Drag all `.swift` files from `ios/CopticHymns/` into your Xcode project navigator (check **Copy items if needed** or keep as folder references).
5. In your target's **Info** tab, add `Privacy - Microphone Usage Description` (already provided in `ios/CopticHymns/Info.plist`) so recording works on iPhone/iPad/Mac.
6. Deploy the root folder (`hymns-app/`) to **Vercel** with these environment variables:
   - `UPSTASH_REDIS_REST_URL` & `UPSTASH_REDIS_REST_TOKEN` (Accounts & Cloud Sync)
   - `RESEND_API_KEY` & `APP_FROM_EMAIL` (Automated Welcome Email on Sign Up)
   - `GEMINI_API_KEY` (AI Recording Correction & AI Hymn Tutor)
   - `GROQ_API_KEY` (Optional fast fallback for AI Hymn Tutor chat)
7. Paste your Vercel URL into the app's **Account** tab → **Backend Server (Vercel)** and tap **Save Server URL**.
8. To bundle audio/PDFs directly into the app later, drag files from `media/` into Xcode's project navigator and reference their filename in `CatalogData.swift` (or import them live inside the app).
