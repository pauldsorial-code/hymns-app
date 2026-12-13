import SwiftUI

enum Theme {
    static let burgundy = Color(red: 124/255, green: 29/255, blue: 38/255)
    static let gold = Color(red: 196/255, green: 154/255, blue: 61/255)
    static let parchment = Color(red: 250/255, green: 246/255, blue: 238/255)
    static let ink = Color(red: 28/255, green: 25/255, blue: 23/255)
}

@main
struct CopticHymnsApp: App {
    @StateObject private var store = AppStore()
    @StateObject private var audio = AudioManager()
    @State private var selectedTab: Int = 0

    var body: some Scene {
        WindowGroup {
            TabView(selection: $selectedTab) {
                LibraryView(selectedTab: $selectedTab)
                    .tabItem {
                        Label("Library", systemImage: "books.vertical.fill")
                    }
                    .tag(0)

                SavedTakesView()
                    .tabItem {
                        Label("Saved Takes", systemImage: "waveform.and.mic")
                    }
                    .tag(1)

                AccountView()
                    .tabItem {
                        Label("Account", systemImage: "person.crop.circle.fill")
                    }
                    .tag(2)
            }
            .tint(Theme.burgundy)
            .environmentObject(store)
            .environmentObject(audio)
        }
    }
}
