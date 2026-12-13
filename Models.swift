import Foundation

struct Moalem: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let initials: String
    let photoURL: String
}

struct LiturgicalSection: Identifiable, Hashable {
    let id: String
    let title: String
    let icon: String
    let children: [LiturgicalSection]
    let starterHymns: [StarterHymn]

    var isLeaf: Bool { children.isEmpty }
}

struct StarterHymn: Identifiable, Hashable {
    let id: String
    let title: String
    let copticTitle: String
    let tune: String
    let lyrics: String
    let hazzatNotes: String
    var audioPath: String? = nil
}

enum HazzatSource: String, CaseIterable, Codable, Identifiable {
    case hazzatCom = "Hazzat.com"
    case bolaMounir = "Bola Mounir Hazzats"

    var id: String { rawValue }
}

struct HymnRecord: Identifiable, Codable, Hashable {
    let id: String
    let moalemId: String
    let sectionPath: String
    var title: String
    var copticTitle: String
    var tune: String
    var lyrics: String
    var hazzatNotes: String
    var referenceAudioFile: String?
    var hazzatComPDFFile: String?
    var bolaMounirPDFFile: String?
    var isMastered: Bool
    var isCustom: Bool

    init(
        id: String,
        moalemId: String,
        sectionPath: String,
        title: String,
        copticTitle: String = "",
        tune: String = "Annual",
        lyrics: String = "",
        hazzatNotes: String = "",
        referenceAudioFile: String? = nil,
        hazzatComPDFFile: String? = nil,
        bolaMounirPDFFile: String? = nil,
        isMastered: Bool = false,
        isCustom: Bool = false
    ) {
        self.id = id
        self.moalemId = moalemId
        self.sectionPath = sectionPath
        self.title = title
        self.copticTitle = copticTitle
        self.tune = tune
        self.lyrics = lyrics
        self.hazzatNotes = hazzatNotes
        self.referenceAudioFile = referenceAudioFile
        self.hazzatComPDFFile = hazzatComPDFFile
        self.bolaMounirPDFFile = bolaMounirPDFFile
        self.isMastered = isMastered
        self.isCustom = isCustom
    }
}

struct SavedTake: Identifiable, Codable, Hashable {
    let id: String
    let hymnId: String
    let hymnTitle: String
    let moalemName: String
    let sectionPath: String
    let fileName: String
    let createdAt: Date
    let durationSeconds: Double
    var aiFeedback: String?
    var lockedIn: Bool
}

struct ChatMessage: Identifiable, Codable, Hashable {
    let id: UUID
    let role: String // "user" or "assistant"
    let content: String
    let timestamp: Date

    init(id: UUID = UUID(), role: String, content: String, timestamp: Date = Date()) {
        self.id = id
        self.role = role
        self.content = content
        self.timestamp = timestamp
    }
}

struct UserSession: Codable {
    var email: String
    var name: String
    var token: String
    var welcomeEmailSent: Bool?
}
