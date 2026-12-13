import Foundation
import Combine

@MainActor
final class AppStore: ObservableObject {
    @Published var hymns: [HymnRecord] = []
    @Published var savedTakes: [SavedTake] = []
    @Published var chatMessages: [ChatMessage] = [
        ChatMessage(
            role: "assistant",
            content: "Blessings! Ask me about any Coptic word, Bohairic pronunciation, liturgical context, or tricky hazza you are practicing."
        )
    ]
    @Published var activeChatHymn: HymnRecord? = nil
    @Published var session: UserSession? = nil
    @Published var apiBaseURL: String = ""
    @Published var isBusy: Bool = false
    @Published var statusMessage: String? = nil

    private let fm = FileManager.default

    var dataDir: URL {
        let base = fm.urls(for: .documentDirectory, in: .userDomainMask).first!
        let dir = base.appendingPathComponent("CopticHymnsData", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    var audioDir: URL {
        let dir = dataDir.appendingPathComponent("Audio", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    var pdfDir: URL {
        let dir = dataDir.appendingPathComponent("HazzatPDFs", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    var takesDir: URL {
        let dir = dataDir.appendingPathComponent("Takes", isDirectory: true)
        try? fm.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    init() {
        if let savedURL = UserDefaults.standard.string(forKey: "hymns_api_base_url"), !savedURL.isEmpty {
            self.apiBaseURL = savedURL
        }
        loadLocalState()
    }

    func setApiBaseURL(_ newURL: String) {
        let trimmed = newURL.trimmingCharacters(in: .whitespacesAndNewlines).trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        apiBaseURL = trimmed
        UserDefaults.standard.set(trimmed, forKey: "hymns_api_base_url")
    }

    // MARK: - Local Persistence

    private func loadLocalState() {
        let decoder = JSONDecoder()
        let hymnsURL = dataDir.appendingPathComponent("hymns.json")
        if let data = try? Data(contentsOf: hymnsURL),
           let decoded = try? decoder.decode([HymnRecord].self, from: data),
           !decoded.isEmpty {
            self.hymns = decoded
        } else {
            self.hymns = CatalogData.moalemeen.flatMap { CatalogData.defaultHymns(for: $0.id) }
            saveLocalState()
        }

        let takesURL = dataDir.appendingPathComponent("takes.json")
        if let data = try? Data(contentsOf: takesURL),
           let decoded = try? decoder.decode([SavedTake].self, from: data) {
            self.savedTakes = decoded
        }

        let sessionURL = dataDir.appendingPathComponent("session.json")
        if let data = try? Data(contentsOf: sessionURL),
           let decoded = try? decoder.decode(UserSession.self, from: data) {
            self.session = decoded
        }
    }

    func saveLocalState() {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        if let data = try? encoder.encode(hymns) {
            try? data.write(to: dataDir.appendingPathComponent("hymns.json"))
        }
        if let data = try? encoder.encode(savedTakes) {
            try? data.write(to: dataDir.appendingPathComponent("takes.json"))
        }
        if let session, let data = try? encoder.encode(session) {
            try? data.write(to: dataDir.appendingPathComponent("session.json"))
        } else {
            try? fm.removeItem(at: dataDir.appendingPathComponent("session.json"))
        }
    }

    // MARK: - Catalog & Media Helpers

    func hymns(for moalemId: String, sectionPath: String) -> [HymnRecord] {
        hymns.filter { $0.moalemId == moalemId && $0.sectionPath == sectionPath }
    }

    func moalemName(for moalemId: String) -> String {
        CatalogData.moalemeen.first(where: { $0.id == moalemId })?.name ?? "Moalem"
    }

    func addCustomHymn(moalemId: String, sectionPath: String, title: String, copticTitle: String, tune: String, lyrics: String, hazzatNotes: String) {
        let item = HymnRecord(
            id: "\(moalemId)::custom-\(UUID().uuidString.prefix(8))",
            moalemId: moalemId,
            sectionPath: sectionPath,
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            copticTitle: copticTitle.trimmingCharacters(in: .whitespacesAndNewlines),
            tune: tune.isEmpty ? "Annual" : tune,
            lyrics: lyrics,
            hazzatNotes: hazzatNotes,
            isMastered: false,
            isCustom: true
        )
        hymns.append(item)
        saveLocalState()
    }

    func toggleMastered(hymnId: String) {
        guard let idx = hymns.firstIndex(where: { $0.id == hymnId }) else { return }
        hymns[idx].isMastered.toggle()
        saveLocalState()
    }

    func importReferenceAudio(from sourceURL: URL, for hymnId: String) throws {
        guard let idx = hymns.firstIndex(where: { $0.id == hymnId }) else { return }
        let accessed = sourceURL.startAccessingSecurityScopedResource()
        defer { if accessed { sourceURL.stopAccessingSecurityScopedResource() } }

        let ext = sourceURL.pathExtension.isEmpty ? "m4a" : sourceURL.pathExtension
        let safeName = "ref_\(UUID().uuidString.prefix(10)).\(ext)"
        let dest = audioDir.appendingPathComponent(safeName)
        if fm.fileExists(atPath: dest.path) { try? fm.removeItem(at: dest) }
        try fm.copyItem(at: sourceURL, to: dest)

        hymns[idx].referenceAudioFile = safeName
        saveLocalState()
    }

    func importHazzatPDF(from sourceURL: URL, source: HazzatSource, for hymnId: String) throws {
        guard let idx = hymns.firstIndex(where: { $0.id == hymnId }) else { return }
        let accessed = sourceURL.startAccessingSecurityScopedResource()
        defer { if accessed { sourceURL.stopAccessingSecurityScopedResource() } }

        let prefix = source == .hazzatCom ? "hazzatcom" : "bolamounir"
        let safeName = "\(prefix)_\(UUID().uuidString.prefix(10)).pdf"
        let dest = pdfDir.appendingPathComponent(safeName)
        if fm.fileExists(atPath: dest.path) { try? fm.removeItem(at: dest) }
        try fm.copyItem(at: sourceURL, to: dest)

        switch source {
        case .hazzatCom:
            hymns[idx].hazzatComPDFFile = safeName
        case .bolaMounir:
            hymns[idx].bolaMounirPDFFile = safeName
        }
        saveLocalState()
    }

    func urlForReferenceAudio(_ fileName: String?) -> URL? {
        guard let fileName, !fileName.isEmpty else { return nil }
        let local = audioDir.appendingPathComponent(fileName)
        if fm.fileExists(atPath: local.path) { return local }
        if let bundled = Bundle.main.url(forResource: fileName, withExtension: nil) { return bundled }
        return nil
    }

    func urlForHazzatPDF(_ fileName: String?) -> URL? {
        guard let fileName, !fileName.isEmpty else { return nil }
        let local = pdfDir.appendingPathComponent(fileName)
        if fm.fileExists(atPath: local.path) { return local }
        if let bundled = Bundle.main.url(forResource: fileName, withExtension: nil) { return bundled }
        return nil
    }

    func urlForTake(_ fileName: String) -> URL {
        takesDir.appendingPathComponent(fileName)
    }

    func newTakeURL() -> (fileName: String, url: URL) {
        let name = "take_\(Int(Date().timeIntervalSince1970))_\(UUID().uuidString.prefix(6)).m4a"
        return (name, takesDir.appendingPathComponent(name))
    }

    func saveTake(hymn: HymnRecord, fileName: String, duration: Double) -> SavedTake {
        let take = SavedTake(
            id: UUID().uuidString,
            hymnId: hymn.id,
            hymnTitle: hymn.title,
            moalemName: moalemName(for: hymn.moalemId),
            sectionPath: hymn.sectionPath,
            fileName: fileName,
            createdAt: Date(),
            durationSeconds: duration,
            aiFeedback: nil,
            lockedIn: false
        )
        savedTakes.insert(take, at: 0)
        saveLocalState()
        return take
    }

    func toggleTakeLockedIn(takeId: String) {
        guard let idx = savedTakes.firstIndex(where: { $0.id == takeId }) else { return }
        savedTakes[idx].lockedIn.toggle()
        saveLocalState()
    }

    func deleteTake(takeId: String) {
        guard let idx = savedTakes.firstIndex(where: { $0.id == takeId }) else { return }
        let file = savedTakes[idx].fileName
        try? fm.removeItem(at: urlForTake(file))
        savedTakes.remove(at: idx)
        saveLocalState()
    }

    // MARK: - AI Recording Correction

    func evaluateTake(takeId: String, hymn: HymnRecord?) async throws -> String {
        guard let idx = savedTakes.firstIndex(where: { $0.id == takeId }) else {
            throw NSError(domain: "AppStore", code: 404, userInfo: [NSLocalizedDescriptionKey: "Take not found."])
        }
        let take = savedTakes[idx]
        let fileURL = urlForTake(take.fileName)
        let audioData = try Data(contentsOf: fileURL)
        let base64 = audioData.base64EncodedString()

        let payload: [String: Any] = [
            "action": "evaluate_audio",
            "hymnTitle": take.hymnTitle,
            "moalem": take.moalemName,
            "sectionPath": take.sectionPath,
            "lyrics": hymn?.lyrics ?? "",
            "hazzatNotes": hymn?.hazzatNotes ?? "",
            "mimeType": "audio/mp4",
            "audioBase64": base64
        ]

        let json = try await postJSON(path: "/api/hymn-ai", payload: payload)
        guard let feedback = json["feedback"] as? String, !feedback.isEmpty else {
            let err = (json["error"] as? String) ?? "AI could not evaluate this recording."
            throw NSError(domain: "AppStore", code: 500, userInfo: [NSLocalizedDescriptionKey: err])
        }
        savedTakes[idx].aiFeedback = feedback
        saveLocalState()
        return feedback
    }

    // MARK: - AI Hymn Tutor Chat

    func sendChatQuestion(_ question: String) async {
        let trimmed = question.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        chatMessages.append(ChatMessage(role: "user", content: trimmed))
        isBusy = true
        defer { isBusy = false }

        let recentHistory = chatMessages.dropLast().suffix(8).map { ["role": $0.role, "content": $0.content] }
        let payload: [String: Any] = [
            "action": "chat",
            "question": trimmed,
            "hymnTitle": activeChatHymn?.title ?? "General Coptic Hymns",
            "moalem": activeChatHymn.map { moalemName(for: $0.moalemId) } ?? "",
            "sectionPath": activeChatHymn?.sectionPath ?? "",
            "lyrics": activeChatHymn?.lyrics ?? "",
            "hazzatNotes": activeChatHymn?.hazzatNotes ?? "",
            "history": recentHistory
        ]

        do {
            let json = try await postJSON(path: "/api/hymn-ai", payload: payload)
            let reply = (json["reply"] as? String) ?? (json["error"] as? String) ?? "Sorry, I could not reach the AI tutor."
            chatMessages.append(ChatMessage(role: "assistant", content: reply))
        } catch {
            chatMessages.append(ChatMessage(role: "assistant", content: "Connection error: \(error.localizedDescription)"))
        }
    }

    // MARK: - Account & Automated Welcome Email

    func signUp(name: String, email: String, password: String) async throws -> Bool {
        let json = try await postJSON(path: "/api/account", payload: [
            "action": "signup",
            "name": name,
            "email": email,
            "password": password
        ])
        guard let token = json["token"] as? String,
              let returnedEmail = json["email"] as? String else {
            throw NSError(domain: "Auth", code: 400, userInfo: [NSLocalizedDescriptionKey: (json["error"] as? String) ?? "Sign up failed."])
        }
        let welcomeSent = (json["welcomeEmailSent"] as? Bool) ?? false
        self.session = UserSession(
            email: returnedEmail,
            name: (json["name"] as? String) ?? name,
            token: token,
            welcomeEmailSent: welcomeSent
        )
        saveLocalState()
        return welcomeSent
    }

    func signIn(email: String, password: String) async throws {
        let json = try await postJSON(path: "/api/account", payload: [
            "action": "signin",
            "email": email,
            "password": password
        ])
        guard let token = json["token"] as? String,
              let returnedEmail = json["email"] as? String else {
            throw NSError(domain: "Auth", code: 401, userInfo: [NSLocalizedDescriptionKey: (json["error"] as? String) ?? "Sign in failed."])
        }
        self.session = UserSession(
            email: returnedEmail,
            name: (json["name"] as? String) ?? email,
            token: token,
            welcomeEmailSent: nil
        )
        saveLocalState()
    }

    func syncToCloud() async throws {
        guard let session else { return }
        let mastered = hymns.filter { $0.isMastered }.map { $0.id }
        let encoder = JSONEncoder()
        let masteredStr = String(data: (try? encoder.encode(mastered)) ?? Data(), encoding: .utf8) ?? "[]"
        let takesMetaStr = String(data: (try? encoder.encode(savedTakes)) ?? Data(), encoding: .utf8) ?? "[]"

        _ = try await postJSON(path: "/api/account", payload: [
            "action": "sync_push",
            "email": session.email,
            "token": session.token,
            "data": [
                "masteredIds": masteredStr,
                "takesMeta": takesMetaStr
            ]
        ])
    }

    func deleteAccount() async throws {
        guard let session else { return }
        _ = try await postJSON(path: "/api/account", payload: [
            "action": "delete_account",
            "email": session.email,
            "token": session.token
        ])
        self.session = nil
        saveLocalState()
    }

    func signOut() {
        self.session = nil
        saveLocalState()
    }

    private func postJSON(path: String, payload: [String: Any]) async throws -> [String: Any] {
        guard !apiBaseURL.isEmpty, let url = URL(string: apiBaseURL + path) else {
            throw NSError(domain: "API", code: 400, userInfo: [NSLocalizedDescriptionKey: "Set your deployed Vercel API URL in the Account tab first."])
        }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.httpBody = try JSONSerialization.data(withJSONObject: payload)

        let (data, response) = try await URLSession.shared.data(for: req)
        let json = (try? JSONSerialization.jsonObject(with: data) as? [String: Any]) ?? [:]
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            let msg = (json["error"] as? String) ?? "Server returned status \(http.statusCode)."
            throw NSError(domain: "API", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: msg])
        }
        return json
    }
}
