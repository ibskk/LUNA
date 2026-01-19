import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var messages: [Message] = []
    @Published var moodEntries: [MoodEntry] = []
    @Published var userName: String = "Friend"
    @Published var apiKey: String = ""
    
    init() {
        loadData()
    }
    
    func loadData() {
        // Load from UserDefaults
        if let savedMessages = UserDefaults.standard.data(forKey: "messages"),
           let decodedMessages = try? JSONDecoder().decode([Message].self, from: savedMessages) {
            messages = decodedMessages
        }
        
        if let savedMoods = UserDefaults.standard.data(forKey: "moodEntries"),
           let decodedMoods = try? JSONDecoder().decode([MoodEntry].self, from: savedMoods) {
            moodEntries = decodedMoods
        }
        
        userName = UserDefaults.standard.string(forKey: "userName") ?? "Friend"
        apiKey = UserDefaults.standard.string(forKey: "apiKey") ?? ""
    }
    
    func saveData() {
        if let encodedMessages = try? JSONEncoder().encode(messages) {
            UserDefaults.standard.set(encodedMessages, forKey: "messages")
        }
        
        if let encodedMoods = try? JSONEncoder().encode(moodEntries) {
            UserDefaults.standard.set(encodedMoods, forKey: "moodEntries")
        }
        
        UserDefaults.standard.set(userName, forKey: "userName")
        UserDefaults.standard.set(apiKey, forKey: "apiKey")
    }
    
    func addMessage(_ message: Message) {
        messages.append(message)
        saveData()
    }
    
    func addMoodEntry(_ entry: MoodEntry) {
        moodEntries.append(entry)
        saveData()
        
        // Analyze patterns and schedule appropriate check-ins
        NotificationManager.shared.schedulePersonalizedCheckIn(basedOn: entry)
    }
    
    func getRecentMoodTrend() -> String {
        let recent = moodEntries.suffix(5)
        let avgMood = recent.map { $0.moodLevel }.reduce(0, +) / max(recent.count, 1)
        
        if avgMood >= 4 {
            return "positive"
        } else if avgMood <= 2 {
            return "struggling"
        } else {
            return "neutral"
        }
    }
}
