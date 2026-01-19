# Emotional Companion iOS App 💜

A compassionate AI-powered emotional support companion that helps you process emotions, track your mood, and receive personalized check-ins.

## Features

### 🤖 Intelligent AI Chatbot
- Powered by Claude (Anthropic's AI)
- Trained to recognize emotional cues in text
- Provides empathetic, supportive responses
- Remembers conversation context and your mood patterns

### 📊 Mood Tracking
- Easy mood logging (1-5 scale)
- Track multiple emotions simultaneously
- Visual mood trends over time
- Add notes to capture context

### 🔔 Smart Notifications
- Daily check-ins (morning, afternoon, evening)
- Personalized notifications based on your mood patterns
- Contextual questions that adapt to how you're feeling
- Example: If you log feeling anxious, you'll get a stress-focused check-in later

### 🔒 Privacy First
- All data stored locally on your device
- API key never shared with anyone but Anthropic
- No third-party analytics or tracking
- You control your data with one-tap clearing

## Setup Instructions

### Prerequisites
1. **Xcode 15+** installed on your Mac
2. **iOS 17+** target device or simulator
3. **Claude API Key** from Anthropic

### Getting Your Claude API Key

1. Visit [console.anthropic.com](https://console.anthropic.com/)
2. Sign up or log in
3. Navigate to API Keys section
4. Create a new API key
5. Copy the key (starts with `sk-ant-`)
6. **Important**: Keep this key secure - treat it like a password

### Installation Steps

1. **Create a new Xcode project:**
   - Open Xcode
   - File → New → Project
   - Choose "App" template
   - Product Name: `EmotionalCompanionApp`
   - Interface: SwiftUI
   - Language: Swift
   - Click "Next" and choose a location

2. **Add the source files:**
   - Delete the default `ContentView.swift` and `EmotionalCompanionApp.swift` files
   - Add all the provided `.swift` files to your project:
     - EmotionalCompanionApp.swift
     - ContentView.swift
     - AppState.swift
     - Models.swift
     - ChatView.swift
     - AIService.swift
     - NotificationManager.swift
     - MoodTrackerView.swift
     - SettingsView.swift

3. **Configure capabilities:**
   - Select your project in the navigator
   - Go to "Signing & Capabilities" tab
   - Add "Push Notifications" capability
   - Add "Background Modes" and check "Remote notifications"

4. **Update Info.plist:**
   Add these privacy descriptions:
   ```xml
   <key>NSUserNotificationsUsageDescription</key>
   <string>We'd like to send you supportive check-ins throughout the day</string>
   ```

5. **Build and Run:**
   - Select your target device or simulator
   - Press Cmd+R or click the Play button
   - The app should launch!

### First-Time Setup in the App

1. **Open the app** on your iOS device
2. **Go to Settings tab** (gear icon)
3. **Enter your name** for personalization
4. **Paste your Claude API key** in the API Key field
5. **Enable notifications** if you want check-ins
6. **Go to Chat tab** and start your first conversation!

## How to Use

### Having Conversations
1. Tap the Chat tab
2. Type your thoughts and feelings
3. The AI companion will respond with empathy and support
4. It remembers your conversation and mood patterns

### Logging Your Mood
1. Tap the Mood tab
2. Click "Log your mood"
3. Rate how you're feeling (1-5)
4. Select emotions you're experiencing
5. Optionally add notes
6. Save - the app will schedule appropriate check-ins

### Customizing Notifications
The app sends three daily check-ins by default:
- **9:00 AM**: Morning check-in
- **2:00 PM**: Afternoon check-in  
- **8:00 PM**: Evening reflection

**Smart notifications** also trigger based on your mood:
- Low mood (1-2) → Check-in in 2 hours
- Anxious/stressed → Check-in in 3 hours
- Good mood (4-5) → Encouraging message in 6 hours

## Understanding the AI

The AI companion is designed to:
- ✅ Listen actively and validate your feelings
- ✅ Ask thoughtful follow-up questions
- ✅ Recognize emotional patterns in your text
- ✅ Suggest healthy coping strategies
- ✅ Provide a safe, judgment-free space

The AI will:
- ❌ Never judge or criticize you
- ❌ Never share your information
- ❌ Never replace professional mental health support

**Important**: If you express thoughts of self-harm, the AI will gently encourage you to contact the 988 Suicide & Crisis Lifeline or speak with a trusted person.

## Privacy & Data

- **Local Storage**: All your conversations and mood data are stored only on your device
- **API Communication**: Messages are sent to Claude's API for processing, following [Anthropic's privacy policy](https://www.anthropic.com/privacy)
- **No Analytics**: We don't collect any analytics or usage data
- **Data Control**: Clear all data anytime from Settings

## Technical Details

### Architecture
- **SwiftUI**: Modern declarative UI framework
- **UserDefaults**: Local data persistence
- **UserNotifications**: Notification scheduling
- **URLSession**: API communication
- **Combine**: Reactive state management

### API Usage
- Model: `claude-sonnet-4-20250514`
- Max tokens per response: 1024
- Conversation context: Last 10 messages
- System prompt optimized for emotional support

### Cost Considerations
This app uses Claude's API which has usage-based pricing:
- Input: ~$3 per million tokens
- Output: ~$15 per million tokens
- Average conversation: ~$0.01-0.05 per session

Monitor your usage at [console.anthropic.com](https://console.anthropic.com/)

## Troubleshooting

### "Invalid API Key" error
- Double-check your API key starts with `sk-ant-`
- Ensure there are no extra spaces
- Verify the key is active in Anthropic console

### Notifications not appearing
- Check Settings → Notifications → EmotionalCompanion is allowed
- Make sure "Enable Check-ins" is turned ON in app settings
- Try restarting the app

### AI responses seem slow
- This is normal - Claude processes thoughtfully
- Check your internet connection
- Try again in a few moments

### Chat history disappeared
- Data is stored locally - reinstalling the app will clear it
- Use "Clear All Data" only if you want to start fresh

## Future Enhancements

Potential features to add:
- [ ] Coping strategy library
- [ ] Breathing exercises and meditation guides
- [ ] Journal export functionality
- [ ] Mood pattern insights with ML
- [ ] Integration with HealthKit
- [ ] Customizable check-in times
- [ ] Emergency contact quick access
- [ ] Dark mode optimization

## Support Resources

If you're in crisis, please reach out:
- **988 Suicide & Crisis Lifeline**: Call or text 988
- **Crisis Text Line**: Text HOME to 741741
- **SAMHSA Helpline**: 1-800-662-4357

## Contributing

This is an open-source educational project. Feel free to:
- Customize the system prompt in `AIService.swift`
- Adjust notification logic in `NotificationManager.swift`
- Modify the UI/UX to your preferences
- Add new features!

## License

This project is provided as-is for educational purposes. Use responsibly.

## Disclaimer

This app is NOT a substitute for professional mental health care. It's designed to be a supportive companion for daily emotional check-ins. If you're experiencing mental health challenges, please consult with a licensed mental health professional.

---

Built with ❤️ to support emotional wellbeing
