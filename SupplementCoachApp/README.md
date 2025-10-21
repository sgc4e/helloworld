# Supplement Coach App - iOS Prototype

A SwiftUI prototype for a smart supplement tracking app that helps users stay consistent with their vitamins and supplements.

## Overview

This is a fully functional iOS app prototype built in SwiftUI that demonstrates:
- Complete onboarding flow
- Daily supplement tracking
- Streak and analytics
- Premium unlock system
- Local data persistence

## Project Structure

```
SupplementCoachApp/
├── SupplementCoachApp.swift      # App entry point
├── Models.swift                   # Data models
├── DataManager.swift              # Business logic & persistence
├── OnboardingView.swift           # First-time user experience
├── MainTabView.swift              # Tab navigation
├── DashboardView.swift            # Main home screen
├── TrendsView.swift               # Analytics & calendar
├── AddSupplementView.swift        # Add new supplements
├── PremiumView.swift              # Unlock screen
└── SettingsView.swift             # Settings & supplement management
```

## Features Implemented

### ✅ Core Features
- [x] Onboarding flow (welcome → select supplement → set time → complete)
- [x] Supplement catalog with 6 predefined options
- [x] Custom supplement creation
- [x] Daily supplement logging ("I took it" button)
- [x] Streak tracking
- [x] Completion rate (monthly)
- [x] Energy & mood check-in
- [x] Local notifications for reminders
- [x] Calendar view (last 4 weeks)
- [x] Settings & supplement management

### ✅ Premium System
- [x] Free tier: 2 supplements max, basic features
- [x] Premium unlock: One-time purchase flow
- [x] Premium features: Unlimited supplements, analytics, smart timing, export

### ✅ Polish
- [x] Haptic feedback on logging
- [x] Clean, minimal UI matching wireframes
- [x] Data persistence with UserDefaults
- [x] Tab navigation
- [x] Responsive layouts

## How to Run

### Option 1: Xcode (Recommended)
1. Open Xcode
2. Create new iOS App project named "SupplementCoachApp"
3. Copy all `.swift` files into the project
4. Select iOS 16.0+ as deployment target
5. Build and run on simulator or device

### Option 2: Manual Setup
1. Create a new Xcode project:
   - Product Name: SupplementCoachApp
   - Interface: SwiftUI
   - Life Cycle: SwiftUI App
   - Language: Swift

2. Replace the default files with the provided code:
   - Delete the default `ContentView.swift`
   - Add all provided `.swift` files
   - Update the `@main` entry point

3. Build and run (⌘R)

## Key User Flows

### First Launch
1. Welcome screen with "Get Started" button
2. Select supplement from catalog
3. Set reminder time
4. Completion screen
5. Main dashboard

### Daily Use
1. Receive notification at scheduled time
2. Open app, tap "I took it"
3. Log energy/mood (optional)
4. See streak update
5. View trends in Trends tab

### Unlock Premium
1. Try to add 3rd supplement (blocked)
2. See premium screen
3. Tap "Unlock Now"
4. Success! All features unlocked

## Data Models

### Supplement
- `id`: UUID
- `name`: String
- `dosage`: String
- `color`: String (hex)
- `icon`: String (emoji)
- `scheduledTime`: Date
- `isCustom`: Bool

### DailyLog
- `id`: UUID
- `date`: Date
- `supplementId`: UUID
- `taken`: Bool
- `takenAt`: Date?
- `energyLevel`: Int? (1-5)
- `moodLevel`: Int? (1-5)

## Technologies Used

- **SwiftUI** - Declarative UI framework
- **Combine** - Reactive data flow with `@Published` properties
- **UserDefaults** - Local data persistence
- **UserNotifications** - Daily reminders
- **UIKit (Haptics)** - Tactile feedback

## Design Principles

1. **Local-first**: All data stored on device by default
2. **Simple & clean**: Minimal, uncluttered interface
3. **Positive reinforcement**: Celebrate streaks, not guilt
4. **Smart defaults**: Predefined catalog with suggestions
5. **One-time pricing**: No subscriptions, own it forever

## Next Steps for Production

To turn this into a production app, you'd need:

1. **StoreKit integration** for real in-app purchases
2. **CloudKit** for optional iCloud backup
3. **Core Data/SwiftData** for more robust persistence
4. **Core ML** for adaptive reminder timing
5. **WidgetKit** for home screen widgets
6. **App Clips** for quick onboarding
7. **Accessibility** - VoiceOver, Dynamic Type, etc.
8. **Localization** - Multiple languages
9. **Analytics** - Mixpanel or Firebase
10. **Testing** - Unit tests, UI tests

## Screenshots Reference

See `WIREFRAMES.md` for detailed screen layouts and user flows.

## License

Prototype code for demonstration purposes.
