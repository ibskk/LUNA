import SwiftUI

struct ChatView: View {
    @EnvironmentObject var appState: AppState
    @State private var messageText = ""
    @State private var isLoading = false
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Messages List
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(appState.messages) { message in
                                MessageBubble(message: message)
                                    .id(message.id)
                            }
                            
                            if isLoading {
                                HStack {
                                    ProgressView()
                                        .padding(.trailing, 8)
                                    Text("Thinking...")
                                        .foregroundColor(.secondary)
                                    Spacer()
                                }
                                .padding(.leading)
                            }
                        }
                        .padding()
                    }
                    .onChange(of: appState.messages.count) { oldValue, newValue in
                        if let lastMessage = appState.messages.last {
                            withAnimation {
                                proxy.scrollTo(lastMessage.id, anchor: .bottom)
                            }
                        }
                    }
                }
                
                // Input Area
                HStack(spacing: 12) {
                    TextField("Share what's on your mind...", text: $messageText, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(1...4)
                        .focused($isTextFieldFocused)
                    
                    Button(action: sendMessage) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(messageText.isEmpty ? .gray : .emberPink)
                    }
                    .disabled(messageText.isEmpty || isLoading)
                }
                .padding()
                .background(Color(.systemBackground))
            }
            .navigationTitle("Luna 🌙")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // Clear chat
                        appState.messages.removeAll()
                        appState.saveData()
                    }) {
                        Image(systemName: "trash")
                    }
                }
            }
        }
    }
    
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let userMessage = Message(text: messageText, isUser: true)
        appState.addMessage(userMessage)
        
        let messageToSend = messageText
        messageText = ""
        isTextFieldFocused = false
        isLoading = true
        
        // Send to AI
        Task {
            await getAIResponse(for: messageToSend)
        }
    }
    
    private func getAIResponse(for userMessage: String) async {
        let response = await AIService.shared.sendMessage(
            userMessage,
            conversationHistory: appState.messages,
            userContext: getUserContext()
        )
        
        DispatchQueue.main.async {
            let aiMessage = Message(text: response, isUser: false)
            appState.addMessage(aiMessage)
            isLoading = false
        }
    }
    
    private func getUserContext() -> String {
        let moodTrend = appState.getRecentMoodTrend()
        let recentMoods = appState.moodEntries.suffix(3)
        let moodSummary = recentMoods.map { "\($0.emotions.joined(separator: ", ")) (level \($0.moodLevel))" }.joined(separator: "; ")
        
        return """
        User name: \(appState.userName)
        Recent mood trend: \(moodTrend)
        Recent emotional states: \(moodSummary.isEmpty ? "No mood data yet" : moodSummary)
        """
    }
}

struct MessageBubble: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
            }
            
            VStack(alignment: message.isUser ? .trailing : .leading, spacing: 4) {
                Text(message.text)
                    .padding(12)
                    .background(message.isUser ?
                        LinearGradient(colors: [.emberPink, .emberMauve], startPoint: .topLeading, endPoint: .bottomTrailing) :
                        LinearGradient(colors: [.emberDark.opacity(0.3), .emberDark.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .foregroundColor(message.isUser ? .white : .primary)
                    .cornerRadius(16)
                
                Text(message.timestamp, style: .time)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            
            if !message.isUser {
                Spacer()
            }
        }
    }
}

struct ChatView_Previews: PreviewProvider {
    static var previews: some View {
        ChatView()
            .environmentObject(AppState())
    }
}
