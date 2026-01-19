# Quick Start Guide - Emotional Companion App

## 5-Minute Setup

### Step 1: Get Your Claude API Key (2 minutes)
1. Go to [console.anthropic.com](https://console.anthropic.com/)
2. Sign up or log in
3. Click "API Keys" in the left menu
4. Click "Create Key"
5. Name it "Emotional Companion"
6. Copy the key (starts with `sk-ant-`)

### Step 2: Create Xcode Project (1 minute)
1. Open Xcode
2. File → New → Project
3. Choose "App" → Next
4. Name: `EmotionalCompanionApp`
5. Interface: SwiftUI
6. Create

### Step 3: Add Files (1 minute)
1. Delete the default `ContentView.swift` and `EmotionalCompanionApp.swift`
2. Drag and drop all 9 provided `.swift` files into Xcode
3. Replace the `Info.plist` with the provided one

### Step 4: Configure (30 seconds)
1. Select project → Signing & Capabilities
2. Add capability: "Push Notifications"
3. Add capability: "Background Modes" → check "Remote notifications"

### Step 5: Run! (30 seconds)
1. Press Cmd+R or click Play
2. App launches on simulator/device
3. Go to Settings → paste your API key
4. Start chatting!

## First Conversation Tips

Try these to get started:
- "I'm feeling stressed about work"
- "I had a great day today and want to talk about it"
- "I'm not sure how I'm feeling right now"

The AI will ask thoughtful follow-up questions and provide support!

## Enable Notifications

Settings → Enable Check-ins → Allow notifications when iOS prompts

You'll get:
- Morning check-in at 9 AM
- Afternoon check-in at 2 PM
- Evening reflection at 8 PM
- Smart check-ins based on your mood

## Tracking Your Mood

1. Tap "Mood" tab
2. Click "Log your mood"
3. Select your mood level (1-5)
4. Pick emotions you're feeling
5. Save

The app will automatically schedule a personalized check-in based on how you're doing!

## Need Help?

- **API key issues**: Make sure it starts with `sk-ant-` and has no spaces
- **No notifications**: Check iOS Settings → Notifications → EmotionalCompanion
- **AI not responding**: Check your internet connection

## Privacy Note

Everything stays on your device. Your API key is only used to talk to Claude. No data is shared with anyone else.

---

**You're all set!** 🎉 Start having supportive conversations with your emotional companion.
