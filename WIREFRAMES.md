# SGAI App - Wireframes & User Flows

## Color Palette
- Primary: Warm orange/coral (#FF8A65)
- Secondary: Soft yellow (#FFD54F)
- Background: Clean white (#FFFFFF)
- Text: Dark gray (#2C3E50)
- Success: Fresh green (#66BB6A)
- Calm: Light blue accent (#64B5F6)

## Typography
- Headings: SF Pro Display (Bold)
- Body: SF Pro Text (Regular)
- Accent: SF Pro Rounded (for numbers/stats)

---

## Screen 1: Onboarding Flow

### Screen 1A: Welcome
```
┌─────────────────────────┐
│                         │
│         ☀️              │
│                         │
│    Welcome to [Name]    │
│                         │
│   Your friendly coach   │
│   for staying consistent│
│   with your supplements │
│                         │
│                         │
│   [Get Started]         │
│                         │
└─────────────────────────┘
```

### Screen 1B: Add First Supplement
```
┌─────────────────────────┐
│  ← Back                 │
│                         │
│  What supplements do    │
│  you take?              │
│                         │
│  Popular:               │
│  ┌─────┐ ┌─────┐       │
│  │ 🟠  │ │ 🔵  │       │
│  │Vit D│ │Mag  │       │
│  └─────┘ └─────┘       │
│  ┌─────┐ ┌─────┐       │
│  │ 🟡  │ │ 🟢  │       │
│  │Ω-3  │ │ B12 │       │
│  └─────┘ └─────┘       │
│                         │
│  [+ Add Custom]         │
│                         │
│         [Next]          │
└─────────────────────────┘
```

### Screen 1C: Set Time
```
┌─────────────────────────┐
│  ← Back                 │
│                         │
│  When do you want to    │
│  take Vitamin D?        │
│                         │
│  ╔═══════════════════╗  │
│  ║                   ║  │
│  ║      8:00 AM      ║  │
│  ║   (Time Picker)   ║  │
│  ║                   ║  │
│  ╚═══════════════════╝  │
│                         │
│  💡 Most people take    │
│     it with breakfast   │
│                         │
│         [Done]          │
└─────────────────────────┘
```

### Screen 1D: Setup Complete
```
┌─────────────────────────┐
│                         │
│         ✨              │
│                         │
│    You're all set!      │
│                         │
│  We'll remind you at    │
│       8:00 AM           │
│                         │
│  Tap to log when you've │
│  taken your vitamins    │
│                         │
│    [Start Tracking]     │
│                         │
└─────────────────────────┘
```

---

## Screen 2: Main Dashboard (Home)

```
┌─────────────────────────────────┐
│  🏠 Today    📊 Trends   ⚙️      │
├─────────────────────────────────┤
│                                 │
│  Good morning! ☀️               │
│  Tuesday, Oct 21                │
│                                 │
│  ┌───────────────────────────┐  │
│  │  YOUR STREAK  🔥          │  │
│  │         12 days            │  │
│  │  ████████████░░░░  80%    │  │
│  └───────────────────────────┘  │
│                                 │
│  Today's Supplements            │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 🟠 Vitamin D    8:00 AM   │  │
│  │    1000 IU                │  │
│  │                           │  │
│  │         [I took it] ✓     │  │
│  └───────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 🔵 Magnesium    8:00 PM   │  │
│  │    400 mg                 │  │
│  │                           │  │
│  │         [Remind me]       │  │
│  └───────────────────────────┘  │
│                                 │
│  How are you feeling?           │
│  Energy: ⚡️⚡️⚡️⚡️⚡️             │
│  Mood:   😴 😐 🙂 😊 🤩        │
│                                 │
│  [+ Add Supplement]             │
│                                 │
└─────────────────────────────────┘
```

### Interaction States:

**After tapping "I took it":**
```
┌───────────────────────────┐
│ ✅ Vitamin D    8:15 AM   │
│    1000 IU                │
│    Logged!  🎉            │
└───────────────────────────┘
```

**Missed reminder (evening):**
```
┌───────────────────────────┐
│ 🟠 Vitamin D              │
│    Missed this morning    │
│                           │
│    [Log anyway] [Skip]    │
└───────────────────────────┘
```

---

## Screen 3: Trends & Analytics

```
┌─────────────────────────────────┐
│  🏠 Today    📊 Trends   ⚙️      │
├─────────────────────────────────┤
│                                 │
│  Your Progress                  │
│                                 │
│  ┌───────────────────────────┐  │
│  │  This Month               │  │
│  │                           │  │
│  │  ████████████████░░  87%  │  │
│  │  26 of 30 days            │  │
│  └───────────────────────────┘  │
│                                 │
│  Calendar View                  │
│  ┌───────────────────────────┐  │
│  │ Sun Mon Tue Wed Thu Fri Sat│ │
│  │  ✅  ✅  ✅  ✅  ✅  ✅  ❌ │ │
│  │  ✅  ✅  ✅  ❌  ✅  ✅  ✅ │ │
│  │  ✅  ✅  ✅  ✅  ✅  🟡  🟡 │ │
│  │  ✅  ✅  ✅  ✅  ✅        │ │
│  └───────────────────────────┘  │
│  🟡 = Today                     │
│                                 │
│  How You're Feeling             │
│  ┌───────────────────────────┐  │
│  │  Energy  ⚡️               │  │
│  │    ┌───────────────┐       │ │
│  │  4 │      ╱        │       │ │
│  │  3 │    ╱   ╲      │       │ │
│  │  2 │  ╱       ╲    │       │ │
│  │  1 │╱           ╲  │       │ │
│  │    └───────────────┘       │ │
│  │    7d  14d  21d  30d       │ │
│  └───────────────────────────┘  │
│                                 │
│  💡 Insight:                    │
│  Your energy is 25% higher on   │
│  weeks you stay consistent      │
│                                 │
└─────────────────────────────────┘
```

---

## Screen 4: Settings

```
┌─────────────────────────────────┐
│  ← Back      Settings            │
├─────────────────────────────────┤
│                                 │
│  My Supplements                 │
│  ┌───────────────────────────┐  │
│  │ 🟠 Vitamin D      8:00 AM │→│
│  │ 🔵 Magnesium      8:00 PM │→│
│  └───────────────────────────┘  │
│                                 │
│  Reminders                      │
│  ┌───────────────────────────┐  │
│  │ 🔔 Notifications    [ON]  │  │
│  │ 🧠 Smart timing     [ON]  │  │
│  │ 📳 Haptics          [ON]  │  │
│  └───────────────────────────┘  │
│                                 │
│  Data                           │
│  ┌───────────────────────────┐  │
│  │ ☁️  iCloud Backup   [OFF] │  │
│  │ 📤 Export Data           │→│
│  └───────────────────────────┘  │
│                                 │
│  Premium                        │
│  ┌───────────────────────────┐  │
│  │ ✨ Unlock All Features    │→│
│  └───────────────────────────┘  │
│                                 │
│  About                          │
│  │ ℹ️  Help & Tips             │→│
│  │ 📧 Contact Support          │→│
│  └───────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

---

## Screen 5: Premium Unlock

```
┌─────────────────────────────────┐
│  ✕                              │
│                                 │
│          ✨                     │
│                                 │
│    Unlock Everything            │
│                                 │
│  ✓ Unlimited supplements        │
│  ✓ Full history & analytics     │
│  ✓ Smart reminder timing        │
│  ✓ Personalized coaching        │
│  ✓ iCloud backup                │
│  ✓ Export your data             │
│  ✓ All future updates           │
│                                 │
│  ┌───────────────────────────┐  │
│  │                           │  │
│  │  One-time payment         │  │
│  │       $6.99               │  │
│  │                           │  │
│  │   Own it forever          │  │
│  │   No subscriptions        │  │
│  │                           │  │
│  └───────────────────────────┘  │
│                                 │
│         [Unlock Now]            │
│                                 │
│      [Restore Purchase]         │
│                                 │
└─────────────────────────────────┘
```

---

## Screen 6: Add Custom Supplement

```
┌─────────────────────────────────┐
│  ✕         New Supplement       │
├─────────────────────────────────┤
│                                 │
│  Name                           │
│  ┌───────────────────────────┐  │
│  │ Vitamin C                 │  │
│  └───────────────────────────┘  │
│                                 │
│  Dosage (optional)              │
│  ┌───────────────────────────┐  │
│  │ 1000 mg                   │  │
│  └───────────────────────────┘  │
│                                 │
│  Icon & Color                   │
│  🟠 🔵 🟢 🟡 🟣 ⚪️ ⚫️         │
│                                 │
│  Time                           │
│  ┌───────────────────────────┐  │
│  │      8:00 AM              │  │
│  └───────────────────────────┘  │
│                                 │
│  Frequency                      │
│  ◉ Every day                    │
│  ○ Specific days                │
│  ○ As needed                    │
│                                 │
│         [Add Supplement]        │
│                                 │
└─────────────────────────────────┘
```

---

## User Flows

### Flow 1: First Time User
```
Launch → Welcome → Add Supplement → Set Time → Complete → Dashboard
```

### Flow 2: Daily Morning Routine
```
Notification arrives → Open app → Tap "I took it" → Quick mood check → See streak update → Close
```

### Flow 3: Check Progress
```
Dashboard → Trends tab → See calendar + energy graph → Read insight → Return
```

### Flow 4: Unlock Premium
```
Settings → Premium → See features → Purchase → Success → All features active
```

---

## Notifications

### Morning Reminder
```
☀️ Good morning!
Time for your vitamins

[I took it] [Snooze 15m]
```

### Evening Reminder
```
🌙 Evening reminder
Don't forget your Magnesium

[I took it] [Snooze]
```

### Streak Celebration
```
🔥 7-day streak!
You're building a real habit

[View Progress]
```

### Gentle Nudge (if missed)
```
No worries!
Back at it today?

[Log now]
```

---

## Animations & Interactions

1. **Check-in animation**: Confetti burst when logging supplement
2. **Streak counter**: Number animates up with haptic feedback
3. **Energy graph**: Draws line with smooth curve
4. **Card swipe**: Swipe supplement card to mark as taken
5. **Icon bounce**: Selected supplement icon bounces slightly
6. **Progress bar**: Fills smoothly with gradient

## Haptic Feedback

- Tap "I took it": Success haptic (medium)
- Complete streak milestone: Celebration haptic pattern
- Swipe to log: Light feedback
- Error/skip: Gentle warning tap
