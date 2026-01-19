import Foundation

struct Message: Identifiable, Codable {
    let id: UUID
    let text: String
    let isUser: Bool
    let timestamp: Date
    let emotionalTone: String?
    
    init(id: UUID = UUID(), text: String, isUser: Bool, timestamp: Date = Date(), emotionalTone: String? = nil) {
        self.id = id
        self.text = text
        self.isUser = isUser
        self.timestamp = timestamp
        self.emotionalTone = emotionalTone
    }
}

struct MoodEntry: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let moodLevel: Int // 1-5 scale
    let emotions: [String]
    let note: String?
    let triggers: [String]?
    
    init(id: UUID = UUID(), timestamp: Date = Date(), moodLevel: Int, emotions: [String], note: String? = nil, triggers: [String]? = nil) {
        self.id = id
        self.timestamp = timestamp
        self.moodLevel = moodLevel
        self.emotions = emotions
        self.note = note
        self.triggers = triggers
    }
}

// Common emotions for selection
enum EmotionType: String, CaseIterable {
    case happy = "Happy"
    case sad = "Sad"
    case anxious = "Anxious"
    case calm = "Calm"
    case angry = "Angry"
    case excited = "Excited"
    case tired = "Tired"
    case stressed = "Stressed"
    case grateful = "Grateful"
    case lonely = "Lonely"
    case peaceful = "Peaceful"
    case overwhelmed = "Overwhelmed"
    
    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .sad: return "😢"
        case .anxious: return "😰"
        case .calm: return "😌"
        case .angry: return "😠"
        case .excited: return "🤩"
        case .tired: return "😴"
        case .stressed: return "😫"
        case .grateful: return "🙏"
        case .lonely: return "😔"
        case .peaceful: return "☮️"
        case .overwhelmed: return "🤯"
        }
    }
}
