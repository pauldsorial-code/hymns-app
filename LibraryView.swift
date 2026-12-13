import SwiftUI

struct LibraryView: View {
    @EnvironmentObject var store: AppStore
    @EnvironmentObject var audio: AudioManager
    @Binding var selectedTab: Int
    @State private var searchText: String = ""

    var body: some View {
        NavigationStack {
            List {
                if !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    let matches = store.hymns.filter {
                        $0.title.localizedCaseInsensitiveContains(searchText) ||
                        $0.copticTitle.localizedCaseInsensitiveContains(searchText) ||
                        $0.sectionPath.localizedCaseInsensitiveContains(searchText)
                    }
                    Section("Matching Hymns (\(matches.count))") {
                        ForEach(matches) { hymn in
                            NavigationLink {
                                HymnDetailView(hymnId: hymn.id, selectedTab: $selectedTab)
                            } label: {
                                HymnRow(hymn: hymn, moalemLabel: store.moalemName(for: hymn.moalemId))
                            }
                        }
                    }
                } else {
                    Section("Hymn Collections") {
                        ForEach(CatalogData.collections) { collection in
                            NavigationLink {
                                CollectionMoalemsView(
                                    collection: collection,
                                    selectedTab: $selectedTab
                                )
                            } label: {
                                Label(collection.name, systemImage: "folder.fill")
                                    .font(.headline)
                                    .foregroundColor(Theme.ink)
                                    .padding(.vertical, 4)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Coptic Hymns")
            .searchable(text: $searchText, prompt: "Search hymns, tunes, or sections")
        }
    }
}

struct CollectionMoalemsView: View {
    let collection: HymnCollection
    @Binding var selectedTab: Int

    var moalems: [Moalem] {
        collection.moalemIds.compactMap { id in
            CatalogData.moalemeen.first { $0.id == id }
        }
    }

    var body: some View {
        List(moalems) { moalem in
            NavigationLink {
                SectionTreeView(
                    moalem: moalem,
                    sections: CatalogData.sectionTree(for: moalem.id),
                    trail: [],
                    selectedTab: $selectedTab
                )
            } label: {
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: moalem.photoURL)) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFill()
                        } else {
                            Text(moalem.initials)
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(Theme.burgundy)
                        }
                    }
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())

                    Text(moalem.name)
                        .font(.headline)
                        .foregroundColor(Theme.ink)
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle(collection.name)
    }
}

struct SectionTreeView: View {
    let moalem: Moalem
    let sections: [LiturgicalSection]
    let trail: [String]
    @Binding var selectedTab: Int

    var body: some View {
        List(sections) { section in
            let nextTrail = trail + [section.title]
            if section.isLeaf {
                NavigationLink {
                    HymnListView(
                        moalem: moalem,
                        sectionTitle: section.title,
                        sectionPath: nextTrail.joined(separator: " › "),
                        selectedTab: $selectedTab
                    )
                } label: {
                    Label(section.title, systemImage: section.icon)
                        .foregroundColor(Theme.ink)
                }
            } else {
                NavigationLink {
                    SectionTreeView(
                        moalem: moalem,
                        sections: section.children,
                        trail: nextTrail,
                        selectedTab: $selectedTab
                    )
                } label: {
                    Label(section.title, systemImage: section.icon)
                        .foregroundColor(Theme.ink)
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(
            AsyncImage(url: URL(string: moalem.photoURL)) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                }
            }
            .opacity(0.18)
            .ignoresSafeArea()
        )
        .navigationTitle(trail.last ?? moalem.name)
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                NavigationLink {
                    AICoachChatView()
                } label: {
                    Label("AI Hymn Tutor", systemImage: "bubble.left.and.bubble.right.fill")
                }
            }
        }
    }
}

struct HymnListView: View {
    @EnvironmentObject var store: AppStore
    let moalem: Moalem
    let sectionTitle: String
    let sectionPath: String
    @Binding var selectedTab: Int

    @State private var showingAddSheet = false
    @State private var newTitle = ""
    @State private var newCoptic = ""
    @State private var newTune = "Annual"
    @State private var newLyrics = ""
    @State private var newNotes = ""

    var hymns: [HymnRecord] {
        store.hymns(for: moalem.id, sectionPath: sectionPath)
    }

    var body: some View {
        List {
            Section(header: Text("\(moalem.name) • \(sectionPath)")) {
                if hymns.isEmpty {
                    Text("No hymns added yet. Tap + to add a hymn with audio and Hazzat PDFs.")
                        .foregroundColor(.secondary)
                        .font(.subheadline)
                } else {
                    ForEach(hymns) { hymn in
                        NavigationLink {
                            HymnDetailView(hymnId: hymn.id, selectedTab: $selectedTab)
                        } label: {
                            HymnRow(hymn: hymn, moalemLabel: nil)
                        }
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(
            AsyncImage(url: URL(string: moalem.photoURL)) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                }
            }
            .opacity(0.18)
            .ignoresSafeArea()
        )
        .navigationTitle(sectionTitle)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingAddSheet = true
                } label: {
                    Label("Add Hymn", systemImage: "plus")
                }
            }
            ToolbarItem(placement: .bottomBar) {
                NavigationLink {
                    AICoachChatView()
                } label: {
                    Label("AI Hymn Tutor", systemImage: "bubble.left.and.bubble.right.fill")
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            NavigationStack {
                Form {
                    Section("Hymn Details") {
                        TextField("Hymn Title", text: $newTitle)
                        TextField("Coptic Title (Optional)", text: $newCoptic)
                        TextField("Tune / Mode (e.g. Annual, Kiahk, Joyous)", text: $newTune)
                    }
                    Section("Lyrics / Text") {
                        TextEditor(text: $newLyrics)
                            .frame(minHeight: 80)
                    }
                    Section("Hazzat Notes") {
                        TextEditor(text: $newNotes)
                            .frame(minHeight: 60)
                    }
                }
                .navigationTitle("Add Hymn")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { showingAddSheet = false }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            store.addCustomHymn(
                                moalemId: moalem.id,
                                sectionPath: sectionPath,
                                title: newTitle,
                                copticTitle: newCoptic,
                                tune: newTune,
                                lyrics: newLyrics,
                                hazzatNotes: newNotes
                            )
                            newTitle = ""
                            newCoptic = ""
                            newLyrics = ""
                            newNotes = ""
                            showingAddSheet = false
                        }
                        .disabled(newTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
            }
        }
    }
}

struct HymnRow: View {
    let hymn: HymnRecord
    let moalemLabel: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(hymn.title)
                    .font(.headline)
                    .foregroundColor(Theme.ink)
                Spacer()
                if hymn.isMastered {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundColor(.green)
                }
            }
            if !hymn.copticTitle.isEmpty {
                Text(hymn.copticTitle)
                    .font(.subheadline)
                    .foregroundColor(Theme.burgundy)
            }
            HStack(spacing: 8) {
                if let moalemLabel {
                    Text(moalemLabel)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                Text(hymn.tune)
                    .font(.caption2)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Theme.gold.opacity(0.2))
                    .clipShape(Capsule())
                if hymn.referenceAudioFile != nil {
                    Label("Audio", systemImage: "waveform")
                        .font(.caption2)
                        .foregroundColor(Theme.burgundy)
                }
                if hymn.hazzatComPDFFile != nil || hymn.bolaMounirPDFFile != nil {
                    Label("Hazzat PDF", systemImage: "doc.text.fill")
                        .font(.caption2)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding(.vertical, 3)
    }
}
