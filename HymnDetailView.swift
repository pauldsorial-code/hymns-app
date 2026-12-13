import SwiftUI
import UniformTypeIdentifiers

struct HymnDetailView: View {
    @EnvironmentObject var store: AppStore
    @EnvironmentObject var audio: AudioManager
    let hymnId: String
    @Binding var selectedTab: Int

    @State private var selectedHazzatSource: HazzatSource = .hazzatCom
    @State private var showingAudioImporter = false
    @State private var showingPDFImporter = false
    @State private var activeRecordingFileName: String? = nil
    @State private var latestTake: SavedTake? = nil
    @State private var isEvaluatingAI = false
    @State private var aiFeedbackText: String? = nil
    @State private var errorAlert: String? = nil

    var hymn: HymnRecord? {
        store.hymns.first(where: { $0.id == hymnId })
    }

    var body: some View {
        Group {
            if let hymn {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        headerCard(hymn)
                        referenceAudioCard(hymn)
                        hazzatPDFCard(hymn)
                        practiceRecorderCard(hymn)
                        lyricsAndNotesCard(hymn)
                    }
                    .padding()
                }
                .background(Theme.parchment.ignoresSafeArea())
                .navigationTitle(hymn.title)
                #if os(iOS)
                .navigationBarTitleDisplayMode(.inline)
                #endif
                .fileImporter(
                    isPresented: $showingAudioImporter,
                    allowedContentTypes: [.audio, .mp3, .mpeg4Audio, .wav],
                    allowsMultipleSelection: false
                ) { result in
                    if case .success(let urls) = result, let url = urls.first {
                        do {
                            try store.importReferenceAudio(from: url, for: hymn.id)
                        } catch {
                            errorAlert = error.localizedDescription
                        }
                    }
                }
                .fileImporter(
                    isPresented: $showingPDFImporter,
                    allowedContentTypes: [.pdf],
                    allowsMultipleSelection: false
                ) { result in
                    if case .success(let urls) = result, let url = urls.first {
                        do {
                            try store.importHazzatPDF(from: url, source: selectedHazzatSource, for: hymn.id)
                        } catch {
                            errorAlert = error.localizedDescription
                        }
                    }
                }
                .alert("Notice", isPresented: Binding(get: { errorAlert != nil }, set: { if !$0 { errorAlert = nil } })) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text(errorAlert ?? "")
                }
            } else {
                Text("Hymn not found.")
            }
        }
    }

    // MARK: - Header Card

    private func headerCard(_ hymn: HymnRecord) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(store.moalemName(for: hymn.moalemId))
                        .font(.caption.weight(.semibold))
                        .foregroundColor(Theme.burgundy)
                    Text(hymn.sectionPath)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    if !hymn.copticTitle.isEmpty {
                        Text(hymn.copticTitle)
                            .font(.title3.weight(.semibold))
                            .foregroundColor(Theme.ink)
                    }
                }
                Spacer()
                Button {
                    store.toggleMastered(hymnId: hymn.id)
                } label: {
                    Label(hymn.isMastered ? "Locked In" : "Lock In", systemImage: hymn.isMastered ? "checkmark.seal.fill" : "seal")
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(hymn.isMastered ? Color.green.opacity(0.18) : Theme.gold.opacity(0.2))
                        .foregroundColor(hymn.isMastered ? .green : Theme.ink)
                        .clipShape(Capsule())
                }
            }

            Button {
                store.activeChatHymn = hymn
                selectedTab = 2
            } label: {
                Label("Confused on a part? Ask AI Hymn Tutor", systemImage: "bubble.left.and.text.bubble.right.fill")
                    .font(.subheadline.weight(.medium))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Theme.burgundy.opacity(0.12))
                    .foregroundColor(Theme.burgundy)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }

    // MARK: - Reference Audio Card

    private func referenceAudioCard(_ hymn: HymnRecord) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Reference Recording", systemImage: "waveform.circle.fill")
                    .font(.headline)
                    .foregroundColor(Theme.burgundy)
                Spacer()
                Button("Import Audio") {
                    showingAudioImporter = true
                }
                .font(.caption.weight(.semibold))
                .buttonStyle(.bordered)
            }

            if let file = hymn.referenceAudioFile, let url = store.urlForReferenceAudio(file) {
                let isThisPlaying = audio.playingFileName == file && audio.isPlaying
                HStack(spacing: 14) {
                    Button {
                        if audio.playingFileName == file {
                            audio.togglePlayPause()
                        } else {
                            audio.play(url: url, identifier: file)
                        }
                    } label: {
                        Image(systemName: isThisPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 38))
                            .foregroundColor(Theme.burgundy)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        if audio.playingFileName == file && audio.duration > 0 {
                            Slider(value: Binding(
                                get: { audio.currentTime },
                                set: { audio.seek(to: $0) }
                            ), in: 0...audio.duration)
                            .tint(Theme.burgundy)
                            HStack {
                                Text(formatTime(audio.currentTime)).font(.caption2)
                                Spacer()
                                Text(formatTime(audio.duration)).font(.caption2)
                            }
                            .foregroundColor(.secondary)
                        } else {
                            Text("Ready to play (\(file))")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                HStack(spacing: 10) {
                    ForEach([Float(0.75), Float(1.0), Float(1.25)], id: \.self) { speed in
                        Button("\(String(format: "%.2gx", speed))") {
                            audio.setRate(speed)
                        }
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(audio.playbackRate == speed ? Theme.burgundy : Color.gray.opacity(0.15))
                        .foregroundColor(audio.playbackRate == speed ? .white : Theme.ink)
                        .clipShape(Capsule())
                    }
                    Spacer()
                    Button {
                        audio.toggleLoop()
                    } label: {
                        Label("Loop", systemImage: "repeat")
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(audio.isLooping ? Theme.gold : Color.gray.opacity(0.15))
                            .foregroundColor(audio.isLooping ? .white : Theme.ink)
                            .clipShape(Capsule())
                    }
                }
            } else {
                Text("No audio uploaded yet. Tap 'Import Audio' to attach an MP3/M4A/WAV recording for \(store.moalemName(for: hymn.moalemId)).")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }

    // MARK: - Hazzat PDF Card

    private func hazzatPDFCard(_ hymn: HymnRecord) -> some View {
        let activePDFFile = selectedHazzatSource == .hazzatCom ? hymn.hazzatComPDFFile : hymn.bolaMounirPDFFile

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Hazzat PDF", systemImage: "doc.richtext.fill")
                    .font(.headline)
                    .foregroundColor(Theme.burgundy)
                Spacer()
                Button("Import PDF") {
                    showingPDFImporter = true
                }
                .font(.caption.weight(.semibold))
                .buttonStyle(.bordered)
            }

            Picker("Hazzat Source", selection: $selectedHazzatSource) {
                ForEach(HazzatSource.allCases) { source in
                    Text(source.rawValue).tag(source)
                }
            }
            .pickerStyle(.segmented)

            if let pdfName = activePDFFile, let pdfURL = store.urlForHazzatPDF(pdfName) {
                PDFViewerView(url: pdfURL)
                    .frame(height: 360)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.2)))
            } else {
                Text("No \(selectedHazzatSource.rawValue) PDF imported yet. Tap 'Import PDF' to load the Hazzat sheet directly inside the app.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }

    // MARK: - Practice Recorder & AI Correction Card

    private func practiceRecorderCard(_ hymn: HymnRecord) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Record Yourself & AI Correction", systemImage: "mic.circle.fill")
                .font(.headline)
                .foregroundColor(Theme.burgundy)

            HStack(spacing: 12) {
                Button {
                    if audio.isRecording {
                        if let result = audio.stopRecording(), let fileName = activeRecordingFileName {
                            let saved = store.saveTake(hymn: hymn, fileName: fileName, duration: result.duration)
                            latestTake = saved
                            aiFeedbackText = nil
                            activeRecordingFileName = nil
                        }
                    } else {
                        let next = store.newTakeURL()
                        activeRecordingFileName = next.fileName
                        audio.startRecording(to: next.url)
                    }
                } label: {
                    Label(audio.isRecording ? "Stop & Save (\(formatTime(audio.recordingElapsed)))" : "Record Take", systemImage: audio.isRecording ? "stop.circle.fill" : "record.circle")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(audio.isRecording ? Color.red : Theme.burgundy)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
            }

            if let take = latestTake {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Button {
                            let url = store.urlForTake(take.fileName)
                            if audio.playingFileName == take.fileName {
                                audio.togglePlayPause()
                            } else {
                                audio.play(url: url, identifier: take.fileName)
                            }
                        } label: {
                            Label(audio.playingFileName == take.fileName && audio.isPlaying ? "Pause Take" : "Play Latest Take", systemImage: "play.fill")
                        }
                        .buttonStyle(.bordered)

                        Spacer()

                        Button {
                            Task {
                                isEvaluatingAI = true
                                defer { isEvaluatingAI = false }
                                do {
                                    aiFeedbackText = try await store.evaluateTake(takeId: take.id, hymn: hymn)
                                } catch {
                                    errorAlert = error.localizedDescription
                                }
                            }
                        } label: {
                            if isEvaluatingAI {
                                ProgressView()
                            } else {
                                Label("AI Correct Take", systemImage: "wand.and.stars")
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Theme.gold)
                        .disabled(isEvaluatingAI)
                    }

                    if let feedback = aiFeedbackText ?? take.aiFeedback {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("AI Moalem Feedback")
                                .font(.caption.weight(.bold))
                                .foregroundColor(Theme.burgundy)
                            Text(feedback)
                                .font(.subheadline)
                                .foregroundColor(Theme.ink)
                        }
                        .padding(12)
                        .background(Theme.parchment)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }

    // MARK: - Lyrics & Notes

    private func lyricsAndNotesCard(_ hymn: HymnRecord) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            if !hymn.lyrics.isEmpty {
                Text("Lyrics / Text")
                    .font(.headline)
                    .foregroundColor(Theme.burgundy)
                Text(hymn.lyrics)
                    .font(.body)
                    .foregroundColor(Theme.ink)
            }
            if !hymn.hazzatNotes.isEmpty {
                Text("Hazzat & Tune Notes")
                    .font(.headline)
                    .foregroundColor(Theme.burgundy)
                    .padding(.top, 4)
                Text(hymn.hazzatNotes)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }

    private func formatTime(_ secs: Double) -> String {
        let total = max(0, Int(secs))
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
