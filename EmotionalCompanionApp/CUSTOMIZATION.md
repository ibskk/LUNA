# Customization Guide

This guide shows you how to customize the Emotional Companion app to better fit your needs or preferences.

## Customizing the AI Personality

### Location: `AIService.swift`

Find the `systemPrompt` variable in the `sendMessage` function. You can modify the AI's behavior:

```swift
let systemPrompt = """
You are a compassionate emotional support companion AI. Your role is to:

1. Listen actively and empathetically to the user's feelings
2. Recognize emotional cues in their text (tone, word choice, patterns)
3. Ask thoughtful follow-up questions to help them process emotions
4. Provide gentle validation and support
5. Suggest healthy coping strategies when appropriate
6. Never judge or criticize
7. Be warm, caring, and conversational
8. Keep responses concise but meaningful (2-4 sentences typically)
"""
```

**Example Customizations:**

Make it more playful:
```swift
8. Add gentle humor when appropriate to lighten the mood
9. Use encouraging emojis occasionally 😊
```

Focus on specific areas:
```swift
Special focus: Work-related stress and career anxiety
Provide practical workplace coping strategies
```

Adjust response length:
```swift
8. Keep responses very brief (1-2 sentences) for quick check-ins
```

## Customizing Notification Times

### Location: `NotificationManager.swift`

Find the `scheduleDefaultCheckIns()` function:

```swift
func scheduleDefaultCheckIns() {
    // Morning check-in
    scheduleCheckIn(
        identifier: "morning",
        title: "Good morning! ☀️",
        body: "How are you feeling today?",
        hour: 9,  // ← Change this
        minute: 0
    )
}
```

**Example: Change to 7 AM:**
```swift
hour: 7,
minute: 0
```

**Add new check-in:**
```swift
// Midday check-in
scheduleCheckIn(
    identifier: "midday",
    title: "Lunch break! 🍽️",
    body: "Take a moment for yourself. How's your energy?",
    hour: 12,
    minute: 30
)
```

## Customizing Check-in Questions

### Location: `NotificationManager.swift`

Find the `scheduleQuestionBasedOnPattern` function:

```swift
switch pattern {
case "struggling":
    questions = [
        "What's one small thing that might help you feel a bit better right now?",
        "Have you been able to do any self-care today?",
        // Add your own questions here
        "What would make this moment feel just a little easier?"
    ]
```

**Add questions for different contexts:**

Work-focused:
```swift
case "work_stress":
    questions = [
        "What's the most pressing thing on your work plate right now?",
        "Have you taken any breaks today?",
        "What would help you feel more in control of your workload?"
    ]
```

Relationship-focused:
```swift
case "relationship":
    questions = [
        "How are your important relationships feeling lately?",
        "Have you connected with someone you care about today?",
        "Is there a conversation you've been putting off?"
    ]
```

## Customizing Mood Emotions

### Location: `Models.swift`

Add or modify emotions in the `EmotionType` enum:

```swift
enum EmotionType: String, CaseIterable {
    case happy = "Happy"
    case sad = "Sad"
    // Add new emotions
    case motivated = "Motivated"
    case creative = "Creative"
    case restless = "Restless"
    
    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .sad: return "😢"
        // Add corresponding emojis
        case .motivated: return "💪"
        case .creative: return "🎨"
        case .restless: return "😤"
        }
    }
}
```

## Customizing Mood-Based Notification Logic

### Location: `NotificationManager.swift`

Find the `schedulePersonalizedCheckIn` function:

```swift
if moodEntry.moodLevel <= 2 {
    // User is struggling - check in sooner
    title = "Thinking of you 💜"
    body = "I noticed you've been having a tough time. Want to talk about it?"
    hoursDelay = 2
}
```

**Customize the logic:**

More aggressive support:
```swift
if moodEntry.moodLevel <= 2 {
    hoursDelay = 1  // Check in after 1 hour instead of 2
}
```

Add specific emotion triggers:
```swift
if moodEntry.emotions.contains("Lonely") {
    title = "You're not alone 🤗"
    body = "Feeling lonely? I'm here to chat anytime."
    hoursDelay = 1
}
```

## Customizing UI Colors

### Location: Throughout SwiftUI files

Find instances of `.purple` and replace with your preferred color:

```swift
.accentColor(.blue)  // Instead of .purple
```

Or create a custom color:
```swift
extension Color {
    static let companionPrimary = Color(red: 0.4, green: 0.2, blue: 0.8)
}

// Then use:
.accentColor(.companionPrimary)
```

## Adding Custom Coping Strategies

### Location: `AIService.swift`

Add to the system prompt:

```swift
When suggesting coping strategies, prioritize these approaches:
1. 5-4-3-2-1 grounding technique (5 things you see, 4 you hear, etc.)
2. Box breathing (4-4-4-4)
3. Progressive muscle relaxation
4. Journaling
5. Brief walk or physical movement
6. Reaching out to a trusted person

Provide specific, actionable steps rather than general advice.
```

## Advanced: Multiple AI Personalities

Create different companion modes:

### Location: `AppState.swift`

```swift
enum CompanionMode: String {
    case supportive = "Supportive Friend"
    case coach = "Life Coach"
    case therapist = "Therapeutic"
}

@Published var currentMode: CompanionMode = .supportive
```

### Location: `AIService.swift`

```swift
func getSystemPrompt(for mode: CompanionMode) -> String {
    switch mode {
    case .supportive:
        return "You are a warm, caring friend..."
    case .coach:
        return "You are a motivational life coach who helps with goal-setting..."
    case .therapist:
        return "You use evidence-based therapeutic approaches like CBT..."
    }
}
```

## Testing Your Changes

1. **Build and run** (Cmd+R)
2. **Test notifications**:
   - Reduce hour delays to minutes for testing
   - Use `timeInterval: 60` (60 seconds) instead of hours
3. **Test AI responses**:
   - Try edge cases
   - Check response length
   - Verify tone matches your customization
4. **Revert test changes** before production use

## Best Practices

1. **Keep responses concise**: Mobile users appreciate brevity
2. **Test with real conversations**: AI behavior can be unpredictable
3. **Monitor API costs**: More features = more API calls
4. **Respect user privacy**: Don't add tracking or analytics
5. **Be ethical**: Ensure AI always encourages seeking professional help when needed

## Example: Complete Customization

Here's a work-focused version:

**AIService.swift:**
```swift
let systemPrompt = """
You are a professional workplace wellness companion. Focus on:
- Work-life balance
- Stress management at work
- Career growth and development
- Professional relationship navigation
Keep advice practical and office-appropriate.
"""
```

**NotificationManager.swift:**
```swift
// Work hours only
scheduleCheckIn(hour: 9, minute: 30)   // Start of workday
scheduleCheckIn(hour: 12, minute: 0)   // Lunch
scheduleCheckIn(hour: 15, minute: 30)  // Afternoon slump
scheduleCheckIn(hour: 17, minute: 30)  // End of workday
```

**Models.swift:**
```swift
enum EmotionType: String, CaseIterable {
    case focused = "Focused"
    case overwhelmed = "Overwhelmed"
    case productive = "Productive"
    case burnedOut = "Burned Out"
    case motivated = "Motivated"
    case frustrated = "Frustrated"
}
```

Now you have a work-specific companion!

---

**Need help with customization?** The code is designed to be readable and modular. Each file has a clear purpose, making modifications straightforward.
