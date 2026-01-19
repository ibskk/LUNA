# Luna - Embers Color Palette & Branding

## About Luna 🌙

Luna (meaning "moon") is your compassionate emotional companion. Like the moon providing gentle light through darkness, Luna offers calming guidance and constant support for your emotional wellbeing.

## Color Palette: "Embers"

The Embers palette evokes warmth, comfort, and the gentle glow of moonlight filtered through warm tones.

### Primary Colors

```swift
// In SwiftUI, use these extensions:
Color.emberDark  // #41436A - Deep twilight blue
Color.emberMauve // #984063 - Warm rose mauve  
Color.emberPink  // #F64668 - Vibrant coral pink
Color.emberPeach // #FE9677 - Soft sunset peach
```

### Color Usage Guide

**Ember Dark (#41436A)**
- Background accents
- Mood level 1 (lowest mood)
- Dark mode backgrounds
- Subtle UI elements

**Ember Mauve (#984063)**
- Secondary accents
- Mood level 2
- Gradient midpoints
- Emotional depth

**Ember Pink (#F64668)** - Primary Brand Color
- Main CTAs and buttons
- Interactive elements
- Mood level 3
- Primary brand presence
- Tab bar selection

**Ember Peach (#FE9677)**
- Highlights and warmth
- Mood level 4
- Success states
- Notification icons
- Cheerful accents

### Gradient Combinations

**Primary Gradient** (User messages, selected states):
```swift
LinearGradient(
    colors: [.emberPink, .emberMauve],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)
```

**Secondary Gradient** (Buttons, highlights):
```swift
LinearGradient(
    colors: [.emberPink.opacity(0.3), .emberPeach.opacity(0.3)],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)
```

**Mood Chart Gradient**:
```swift
LinearGradient(
    colors: [.emberPink, .emberMauve],
    startPoint: .leading,
    endPoint: .trailing
)
```

## Typography

- **Headlines**: San Francisco (SF Pro) - Bold
- **Body**: San Francisco (SF Pro) - Regular
- **Captions**: San Francisco (SF Pro) - Regular, smaller size

## Iconography

- **Luna's Symbol**: 🌙 (Crescent moon)
- **Primary Icon Style**: SF Symbols, filled versions for selected states
- **Mood Tracking**: Emoji-based (😢 😕 😐 🙂 😄)

## Brand Voice

**Tone**: Warm, gentle, supportive, calming
**Personality**: Like a trusted friend who's always there
**Language**: 
- Conversational but caring
- "I'm here for you" not "The system is available"
- "Luna here" not "AI assistant"
- Moon/light metaphors when appropriate

### Example Copy

✅ Good:
- "Luna is here for you 💜"
- "Like the moon, I'm always here"
- "Let's explore that feeling together"

❌ Avoid:
- "AI system initialized"
- "Processing your emotions"
- "Error: mood not found"

## UI Design Principles

1. **Softness**: Rounded corners (12-16px radius)
2. **Gradients over flat**: Use gradients for depth and warmth
3. **Breathing room**: Generous padding and spacing
4. **Emotion-first**: Colors change based on emotional context
5. **Accessible**: High contrast text, clear hierarchy

## Mood Level Color System

```
Level 5 (Great):     Green (positive growth)
Level 4 (Good):      Ember Peach (warm positivity)
Level 3 (Okay):      Ember Pink (neutral engagement)
Level 2 (Struggling): Ember Mauve (concern)
Level 1 (Low):       Ember Dark (serious attention)
```

## Notification Style

**Format**: "[Luna's action] [emoji]"

Examples:
- "Luna is here for you 💜"
- "Luna checking in 🌟"
- "Luna's stress check-in 🌸"
- "Good morning! 🌙"

## Message Bubbles

**User Messages**:
- Gradient: Pink → Mauve
- Corner radius: 16px
- White text
- Right-aligned

**Luna's Messages**:
- Gradient: Ember Dark (30% opacity) → Ember Dark (20% opacity)
- Corner radius: 16px
- Primary text color
- Left-aligned

## Accessibility

- All text meets WCAG AA standards
- Color is never the only indicator
- VoiceOver labels for all interactive elements
- Haptic feedback for important actions
- Dark mode support through system colors

## Animation Style

- **Gentle**: Ease in/out curves
- **Quick**: 0.2-0.3s duration
- **Purposeful**: Animations guide attention
- **Moonlight-inspired**: Soft fades and glows

## Emojis Usage

Luna uses emojis thoughtfully:
- 🌙 - Luna's signature
- 💜 - Emotional support
- ✨ - Encouragement
- 🌸 - Calm and care
- 💭 - Thoughtful questions
- 🌟 - Check-ins

Avoid: Excessive emojis, emojis that feel forced

## Implementation Notes

The color extensions are defined in `ContentView.swift`:

```swift
extension Color {
    static let emberDark = Color(hex: "41436A")
    static let emberMauve = Color(hex: "984063")
    static let emberPink = Color(hex: "F64668")
    static let emberPeach = Color(hex: "FE9677")
    
    init(hex: String) {
        // Hex color initializer
    }
}
```

Use throughout the app:
- `.accentColor(.emberPink)` for tab bar
- `.foregroundColor(.emberPink)` for primary actions
- Gradients for depth and warmth
- `.emberPeach` for notifications

## Marketing Copy

**App Store Description**:
"Luna 🌙 - Your emotional companion who's always there. Like moonlight guiding you through darkness, Luna provides gentle support, mood tracking, and personalized check-ins powered by AI. Track your emotions, have supportive conversations, and receive caring notifications that adapt to how you're feeling."

**Key Features**:
- 🌙 AI companion trained in emotional support
- 📊 Beautiful mood tracking with insights
- 🔔 Smart notifications that care
- 🔒 Private - everything stays on your device
- 💜 Warm, Embers-inspired design

---

**Luna: Gentle guidance through life's emotional landscape. 🌙**
