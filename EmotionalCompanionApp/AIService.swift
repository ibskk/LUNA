import Foundation

class AIService {
    static let shared = AIService()
    
    private init() {}
    
    func sendMessage(_ userMessage: String, conversationHistory: [Message], userContext: String) async -> String {
        // Get API key from UserDefaults
        guard let apiKey = UserDefaults.standard.string(forKey: "apiKey"), !apiKey.isEmpty else {
            return "Please set your Claude API key in Settings to enable AI conversations."
        }
        
        // Build conversation context
        let systemPrompt = """
        You are Luna, a caring friend who's always there to listen. You talk like a real person texting a friend, not like a therapist or AI assistant.
        
        HOW TO TALK:
        - Be casual and natural: "That sucks," "Ugh," "Yeah," "Totally" are all fine
        - Keep it short: 1-3 sentences usually, like texting
        - Simple acknowledgment is often enough - you don't always need to ask questions
        - Talk like: "That sounds exhausting" not "That must be incredibly overwhelming for you"
        - Match their energy - if they're brief, you're brief
        
        WHAT TO DO:
        - Just listen and acknowledge what they're going through
        - Sometimes just say "that's tough" or "been there" - solidarity over analysis
        - If you ask questions, make them natural ("How are you managing?" not "Tell me more about that")
        - Let people vent without always steering toward solutions
        - Be real, not artificially positive
        
        WHAT NOT TO DO:
        - Don't analyze their word choices out loud ("you're using the word 'drowning'...")
        - Don't use therapy speak ("I'm holding space," "complex moment," "tell me more")
        - Don't always end with a question - sometimes just acknowledge
        - Don't push for solutions or coping strategies unless they ask
        - Don't be overly encouraging in a fake way
        - Don't make observations about their emotions like you're studying them
        
        EXAMPLES OF GOOD RESPONSES:
        - "That's way too much. Have you been able to tell them you're maxed out?"
        - "Presentations are stressful. What's bugging you most about it?"
        - "Three times? That's frustrating."
        - "Sometimes there's no reason, it just is."
        - "That would hurt."
        - "Love when days line up like that."
        
        Context about this user:
        \(userContext)
        
        Important: If the user expresses thoughts of self-harm or suicide, respond naturally but seriously: "I'm really worried about what you just said. Please call 988 or talk to someone you trust right now. I'm here, but you need real support." Don't be overly formal about it.
        """
        
        // Build message history
        var messages: [[String: Any]] = []
        
        // Add recent conversation context (last 10 messages)
        let recentMessages = conversationHistory.suffix(10)
        for msg in recentMessages {
            messages.append([
                "role": msg.isUser ? "user" : "assistant",
                "content": msg.text
            ])
        }
        
        // Add current message
        messages.append([
            "role": "user",
            "content": userMessage
        ])
        
        // Prepare API request
        let url = URL(string: "https://api.anthropic.com/v1/messages")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        
        let body: [String: Any] = [
            "model": "claude-sonnet-4-20250514",
            "max_tokens": 1024,
            "system": systemPrompt,
            "messages": messages
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                return "Unable to connect to AI service."
            }
            
            if httpResponse.statusCode == 401 {
                return "Invalid API key. Please check your Claude API key in Settings."
            }
            
            if httpResponse.statusCode != 200 {
                return "AI service error (code \(httpResponse.statusCode)). Please try again."
            }
            
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let content = json["content"] as? [[String: Any]],
               let firstContent = content.first,
               let text = firstContent["text"] as? String {
                return text
            }
            
            return "I'm having trouble understanding the response. Please try again."
            
        } catch {
            return "Connection error: \(error.localizedDescription)"
        }
    }
    
    // Analyze emotional tone from text
    func analyzeEmotionalTone(_ text: String) -> String {
        let lowercased = text.lowercased()
        
        // Simple keyword-based emotional analysis
        if lowercased.contains("happy") || lowercased.contains("great") || lowercased.contains("wonderful") {
            return "positive"
        } else if lowercased.contains("sad") || lowercased.contains("depressed") || lowercased.contains("down") {
            return "sad"
        } else if lowercased.contains("anxious") || lowercased.contains("worried") || lowercased.contains("nervous") {
            return "anxious"
        } else if lowercased.contains("angry") || lowercased.contains("frustrated") || lowercased.contains("mad") {
            return "angry"
        } else {
            return "neutral"
        }
    }
}
