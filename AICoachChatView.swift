import SwiftUI

struct AICoachChatView: View {
    @EnvironmentObject var store: AppStore
    @State private var inputText: String = ""

    private let starterPrompts = [
        "How do I pronounce the Bohairic Coptic words here?",
        "Break down the tricky hazza step by step.",
        "When is this hymn chanted in the church?",
        "What does this hymn mean in English?"
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if let hymn = store.activeChatHymn {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Asking about: \(hymn.title)")
                                .font(.caption.weight(.bold))
                                .foregroundColor(Theme.burgundy)
                            Text("\(store.moalemName(for: hymn.moalemId)) • \(hymn.sectionPath)")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Button("Clear") {
                            store.activeChatHymn = nil
                        }
                        .font(.caption)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    .background(Theme.gold.opacity(0.15))
                }

                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(store.chatMessages) { msg in
                                HStack {
                                    if msg.role == "user" { Spacer(minLength: 40) }
                                    Text(msg.content)
                                        .font(.subheadline)
                                        .padding(12)
                                        .background(msg.role == "user" ? Theme.burgundy : Color.white)
                                        .foregroundColor(msg.role == "user" ? .white : Theme.ink)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                        .shadow(color: .black.opacity(0.04), radius: 3, y: 1)
                                    if msg.role != "user" { Spacer(minLength: 40) }
                                }
                                .id(msg.id)
                            }
                            if store.isBusy {
                                HStack {
                                    ProgressView("Thinking...")
                                        .font(.caption)
                                        .padding(10)
                                        .background(Color.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 12))
                                    Spacer()
                                }
                            }
                        }
                        .padding()
                    }
                    .background(Theme.parchment)
                    .onChange(of: store.chatMessages.count) { _, _ in
                        if let last = store.chatMessages.last {
                            withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                        }
                    }
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(starterPrompts, id: \.self) { prompt in
                            Button(prompt) {
                                Task { await store.sendChatQuestion(prompt) }
                            }
                            .font(.caption)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color.white)
                            .foregroundColor(Theme.burgundy)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(Theme.burgundy.opacity(0.25)))
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                .background(Theme.parchment)

                HStack(spacing: 10) {
                    TextField("Ask about a word, tune, or hazza...", text: $inputText, axis: .vertical)
                        .lineLimit(1...4)
                        .padding(10)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.25)))

                    Button {
                        let q = inputText
                        inputText = ""
                        Task { await store.sendChatQuestion(q) }
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(Theme.burgundy)
                    }
                    .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || store.isBusy)
                }
                .padding()
                .background(Theme.parchment)
            }
            .navigationTitle("AI Hymn Tutor")
        }
    }
}
