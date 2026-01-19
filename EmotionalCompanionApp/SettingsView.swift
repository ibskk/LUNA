import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var apiKey: String = ""
    @State private var userName: String = ""
    @State private var notificationsEnabled: Bool = false
    @State private var showingApiKeyInfo = false
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .foregroundStyle(
                                LinearGradient(colors: [.emberPink, .emberMauve], startPoint: .topLeading, endPoint: .bottomTrailing)
                            )
                            .font(.system(size: 50))
                        
                        VStack(alignment: .leading, spacing: 4) {
                            TextField("Your name", text: $userName)
                                .font(.headline)
                            Text("Personalize your experience")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Claude API Key")
                                .fontWeight(.medium)
                            
                            Spacer()
                            
                            Button(action: { showingApiKeyInfo = true }) {
                                Image(systemName: "info.circle")
                                    .foregroundColor(.emberPink)
                            }
                        }
                        
                        SecureField("sk-ant-...", text: $apiKey)
                            .textContentType(.password)
                            .autocapitalization(.none)
                            .font(.system(.body, design: .monospaced))
                        
                        Text("Required for AI conversations")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text("AI Configuration")
                } footer: {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Your API key is stored locally on your device and is only used to communicate with Claude.")
                        
                        if !apiKey.isEmpty {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                                Text("API key configured")
                                    .foregroundColor(.green)
                            }
                            .font(.caption)
                        }
                    }
                }
                
                Section("Notifications") {
                    Toggle("Enable Check-ins", isOn: $notificationsEnabled)
                    
                    if notificationsEnabled {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("You'll receive:")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            
                            NotificationTimeRow(time: "9:00 AM", description: "Morning check-in")
                            NotificationTimeRow(time: "2:00 PM", description: "Afternoon check-in")
                            NotificationTimeRow(time: "8:00 PM", description: "Evening reflection")
                            
                            Text("Plus personalized check-ins based on your mood patterns")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.top, 4)
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                Section("Data") {
                    Button(role: .destructive, action: clearAllData) {
                        HStack {
                            Image(systemName: "trash")
                            Text("Clear All Data")
                        }
                    }
                }
                
                Section {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("About Luna")
                                .font(.headline)
                            Text("🌙")
                                .font(.title2)
                        }
                        
                        Text("Luna is your compassionate emotional companion, designed to provide supportive conversations and help you track your emotional wellbeing. Like the moon, Luna offers gentle guidance through dark times and a constant, calming presence.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text("If you're experiencing a crisis, please contact:")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .padding(.top, 8)
                        
                        Link("988 Suicide & Crisis Lifeline", destination: URL(string: "tel:988")!)
                            .font(.subheadline)
                        
                        Text("Version 1.0")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.top, 8)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Settings")
            .onAppear {
                loadSettings()
            }
            .onChange(of: apiKey) { oldValue, newValue in
                saveSettings()
            }
            .onChange(of: userName) { oldValue, newValue in
                saveSettings()
            }
            .onChange(of: notificationsEnabled) { oldValue, newValue in
                if newValue {
                    NotificationManager.shared.scheduleDefaultCheckIns()
                } else {
                    NotificationManager.shared.cancelAllNotifications()
                }
                UserDefaults.standard.set(newValue, forKey: "notificationsEnabled")
            }
            .alert("Getting Your API Key", isPresented: $showingApiKeyInfo) {
                Button("Open Anthropic Console", action: {
                    if let url = URL(string: "https://console.anthropic.com/") {
                        UIApplication.shared.open(url)
                    }
                })
                Button("OK", role: .cancel) { }
            } message: {
                Text("To use this app, you'll need a Claude API key from Anthropic. Visit console.anthropic.com, sign up or log in, and create an API key. The key will start with 'sk-ant-'.")
            }
        }
    }
    
    private func loadSettings() {
        apiKey = UserDefaults.standard.string(forKey: "apiKey") ?? ""
        userName = UserDefaults.standard.string(forKey: "userName") ?? ""
        notificationsEnabled = UserDefaults.standard.bool(forKey: "notificationsEnabled")
    }
    
    private func saveSettings() {
        UserDefaults.standard.set(apiKey, forKey: "apiKey")
        UserDefaults.standard.set(userName, forKey: "userName")
        appState.apiKey = apiKey
        appState.userName = userName
    }
    
    private func clearAllData() {
        appState.messages.removeAll()
        appState.moodEntries.removeAll()
        appState.saveData()
    }
}

struct NotificationTimeRow: View {
    let time: String
    let description: String
    
    var body: some View {
        HStack {
            Image(systemName: "bell.fill")
                .foregroundColor(.emberPeach)
                .font(.caption)
            Text(time)
                .font(.caption)
                .fontWeight(.medium)
            Text("·")
                .foregroundColor(.secondary)
            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(AppState())
    }
}
