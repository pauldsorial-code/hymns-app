import SwiftUI

struct SavedTakesView: View {
    @EnvironmentObject var store: AppStore
    @EnvironmentObject var audio: AudioManager
    @State private var evaluatingTakeId: String? = nil
    @State private var errorAlert: String? = nil

    var body: some View {
        NavigationStack {
            List {
                if store.savedTakes.isEmpty {
                    VStack(spacing: 10) {
                        Image(systemName: "mic.slash")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)
                        Text("No Saved Recordings Yet")
                            .font(.headline)
                        Text("Open any hymn in the Library tab and record yourself chanting to lock it in and get AI feedback.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 36)
                } else {
                    ForEach(store.savedTakes) { take in
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(take.hymnTitle)
                                        .font(.headline)
                                        .foregroundColor(Theme.ink)
                                    Text("\(take.moalemName) • \(take.sectionPath)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                    Text("\(take.createdAt.formatted(date: .abbreviated, time: .shortened)) • \(formatTime(take.durationSeconds))")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                Button {
                                    store.toggleTakeLockedIn(takeId: take.id)
                                } label: {
                                    Image(systemName: take.lockedIn ? "checkmark.seal.fill" : "seal")
                                        .foregroundColor(take.lockedIn ? .green : .secondary)
                                }
                                .buttonStyle(.plain)
                            }

                            HStack(spacing: 12) {
                                Button {
                                    let url = store.urlForTake(take.fileName)
                                    if audio.playingFileName == take.fileName {
                                        audio.togglePlayPause()
                                    } else {
                                        audio.play(url: url, identifier: take.fileName)
                                    }
                                } label: {
                                    Label(
                                        audio.playingFileName == take.fileName && audio.isPlaying ? "Pause" : "Play",
                                        systemImage: audio.playingFileName == take.fileName && audio.isPlaying ? "pause.fill" : "play.fill"
                                    )
                                }
                                .buttonStyle(.bordered)

                                Button {
                                    Task {
                                        evaluatingTakeId = take.id
                                        defer { evaluatingTakeId = nil }
                                        let hymn = store.hymns.first(where: { $0.id == take.hymnId })
                                        do {
                                            _ = try await store.evaluateTake(takeId: take.id, hymn: hymn)
                                        } catch {
                                            errorAlert = error.localizedDescription
                                        }
                                    }
                                } label: {
                                    if evaluatingTakeId == take.id {
                                        ProgressView()
                                    } else {
                                        Label(take.aiFeedback == nil ? "AI Correct" : "Re-evaluate", systemImage: "wand.and.stars")
                                    }
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(Theme.gold)
                                .disabled(evaluatingTakeId != nil)
                            }

                            if let feedback = take.aiFeedback {
                                Text(feedback)
                                    .font(.caption)
                                    .foregroundColor(Theme.ink)
                                    .padding(10)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Theme.parchment)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                            }
                        }
                        .padding(.vertical, 6)
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                store.deleteTake(takeId: take.id)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Saved Takes")
            .alert("AI Feedback Error", isPresented: Binding(get: { errorAlert != nil }, set: { if !$0 { errorAlert = nil } })) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorAlert ?? "")
            }
        }
    }

    private func formatTime(_ secs: Double) -> String {
        let total = max(0, Int(secs))
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
