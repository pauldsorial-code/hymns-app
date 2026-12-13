import SwiftUI

struct AccountView: View {
    @EnvironmentObject var store: AppStore
    @State private var isSignUpMode = true
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var copticRank = ""
    @State private var apiURLInput = ""
    @State private var statusBanner: String? = nil
    @State private var isSubmitting = false
    @State private var confirmDelete = false

    private let copticRanks = [
        "Chanter (Psaltos)",
        "Reader",
        "Subdeacon",
        "Full Deacon",
        "Arch-Deacon"
    ]

    var body: some View {
        NavigationStack {
            Form {
                if let session = store.session {
                    Section("Signed In") {
                        LabeledContent("Name", value: session.name)
                        LabeledContent("Email", value: session.email)
                        if session.welcomeEmailSent == true {
                            Label("Welcome email sent to \(session.email)", systemImage: "envelope.badge.fill")
                                .font(.caption)
                                .foregroundColor(.green)
                        }
                        Button("Sync Progress to Cloud") {
                            Task {
                                isSubmitting = true
                                defer { isSubmitting = false }
                                do {
                                    try await store.syncToCloud()
                                    statusBanner = "Progress synced to cloud."
                                } catch {
                                    statusBanner = error.localizedDescription
                                }
                            }
                        }
                        Button("Sign Out", role: .cancel) {
                            store.signOut()
                            statusBanner = "Signed out."
                        }
                        Button("Delete Account", role: .destructive) {
                            confirmDelete = true
                        }
                    }
                } else {
                    Section(isSignUpMode ? "Create Account" : "Sign In") {
                        Picker("Mode", selection: $isSignUpMode) {
                            Text("Create Account").tag(true)
                            Text("Sign In").tag(false)
                        }
                        .pickerStyle(.segmented)

                        if isSignUpMode {
                            TextField("Full Name", text: $name)
                        }
                        TextField("Email Address", text: $email)
                            #if os(iOS)
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            #endif
                        SecureField("Password (6+ characters)", text: $password)
                        if isSignUpMode {
                            Picker("Please Select your Coptic Rank", selection: $copticRank) {
                                Text("Please Select your Coptic Rank").tag("")
                                ForEach(copticRanks, id: \.self) { rank in
                                    Text(rank).tag(rank)
                                }
                            }
                        }

                        Button {
                            Task {
                                isSubmitting = true
                                defer { isSubmitting = false }
                                do {
                                    if isSignUpMode {
                                        let mailSent = try await store.signUp(name: name, email: email, password: password)
                                        statusBanner = mailSent
                                            ? "Account created! A welcome email was sent to \(email)."
                                            : "Account created! (Set RESEND_API_KEY in Vercel to enable automated welcome emails.)"
                                    } else {
                                        try await store.signIn(email: email, password: password)
                                        statusBanner = "Welcome back!"
                                    }
                                    password = ""
                                } catch {
                                    statusBanner = error.localizedDescription
                                }
                            }
                        } label: {
                            if isSubmitting {
                                ProgressView()
                            } else {
                                Text(isSignUpMode ? "Create Account" : "Sign In")
                                    .frame(maxWidth: .infinity)
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Theme.burgundy)
                        .disabled(email.isEmpty || password.count < 6 || isSubmitting)
                    }
                }

                if let statusBanner {
                    Section("Status") {
                        Text(statusBanner)
                            .font(.subheadline)
                            .foregroundColor(Theme.burgundy)
                    }
                }

                Section("Backend Server (Vercel)") {
                    TextField("Enter deployed backend URL", text: $apiURLInput)
                        #if os(iOS)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        #endif
                    Button("Save Server URL") {
                        store.setApiBaseURL(apiURLInput)
                        statusBanner = "Saved backend server URL."
                    }
                    Text("Used for Account Sign Up, automated Welcome Emails, AI Recording Correction, and AI Hymn Tutor.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Account")
            .onAppear {
                apiURLInput = store.apiBaseURL
            }
            .confirmationDialog("Delete your account permanently?", isPresented: $confirmDelete) {
                Button("Delete Account", role: .destructive) {
                    Task {
                        do {
                            try await store.deleteAccount()
                            statusBanner = "Account deleted."
                        } catch {
                            statusBanner = error.localizedDescription
                        }
                    }
                }
            }
        }
    }
}
