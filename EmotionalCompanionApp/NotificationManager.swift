import Foundation
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()
    
    private init() {}
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Notification permission granted")
                self.scheduleDefaultCheckIns()
            } else if let error = error {
                print("Notification permission error: \(error.localizedDescription)")
            }
        }
    }
    
    func scheduleDefaultCheckIns() {
        // Morning check-in
        scheduleCheckIn(
            identifier: "morning",
            title: "Good morning! 🌙",
            body: "Luna here. How are you feeling today?",
            hour: 9,
            minute: 0
        )
        
        // Afternoon check-in
        scheduleCheckIn(
            identifier: "afternoon",
            title: "Checking in 🌤️",
            body: "It's Luna. How's your day going?",
            hour: 14,
            minute: 0
        )
        
        // Evening reflection
        scheduleCheckIn(
            identifier: "evening",
            title: "Evening reflection 🌙",
            body: "Luna here. Take a moment to reflect on your day. What's on your mind?",
            hour: 20,
            minute: 0
        )
    }
    
    func scheduleCheckIn(identifier: String, title: String, body: String, hour: Int, minute: Int) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        content.badge = 1
        
        var dateComponents = DateComponents()
        dateComponents.hour = hour
        dateComponents.minute = minute
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling notification: \(error.localizedDescription)")
            }
        }
    }
    
    func schedulePersonalizedCheckIn(basedOn moodEntry: MoodEntry) {
        // Analyze the mood entry and schedule appropriate follow-up
        let identifier = "personalized_\(UUID().uuidString)"
        
        var title = ""
        var body = ""
        var hoursDelay = 4
        
        if moodEntry.moodLevel <= 2 {
            // User is struggling - check in sooner
            title = "Luna is here for you 💜"
            body = "I noticed you've been having a tough time. Want to talk about it?"
            hoursDelay = 2
        } else if moodEntry.emotions.contains("Anxious") || moodEntry.emotions.contains("Stressed") {
            title = "Luna's stress check-in 🌸"
            body = "How are you managing your stress? I'm here to listen."
            hoursDelay = 3
        } else if moodEntry.moodLevel >= 4 {
            // User is doing well - encourage reflection
            title = "Luna says keep it going! ✨"
            body = "You've been doing well lately. What's been helping?"
            hoursDelay = 6
        } else {
            // Neutral - general check-in
            title = "Luna checking in 🌟"
            body = "Just checking in. How are you feeling?"
            hoursDelay = 4
        }
        
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: TimeInterval(hoursDelay * 3600), repeats: false)
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error scheduling personalized notification: \(error.localizedDescription)")
            }
        }
    }
    
    func scheduleQuestionBasedOnPattern(pattern: String) {
        let identifier = "pattern_based_\(UUID().uuidString)"
        
        var questions: [String] = []
        
        switch pattern {
        case "struggling":
            questions = [
                "What's one small thing that might help you feel a bit better right now?",
                "Have you been able to do any self-care today?",
                "Is there someone you trust who you could reach out to?",
                "What's been the hardest part of your day?"
            ]
        case "positive":
            questions = [
                "What's been bringing you joy lately?",
                "How have you been taking care of yourself?",
                "What accomplishment are you proud of recently?",
                "What are you grateful for today?"
            ]
        default:
            questions = [
                "What's on your mind right now?",
                "How's your energy level today?",
                "Is there anything you need to get off your chest?",
                "What would make today a little better?"
            ]
        }
        
        let randomQuestion = questions.randomElement() ?? "How are you doing?"
        
        let content = UNMutableNotificationContent()
        content.title = "Luna has a question 💭"
        content.body = randomQuestion
        content.sound = .default
        
        // Schedule for tomorrow at a random time between 10 AM and 8 PM
        let randomHour = Int.random(in: 10...20)
        var dateComponents = DateComponents()
        dateComponents.hour = randomHour
        dateComponents.minute = 0
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func cancelAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
