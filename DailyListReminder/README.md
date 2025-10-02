# Daily List Reminder App

A private iOS application that allows you to capture daily reminders via voice or text input, store them locally, and review them in a simple checklist view. The app supports hands-free addition of reminders through Siri Shortcuts.

## Features

✅ **Voice Input**: Tap "Voice Add" to record reminders using speech-to-text  
✅ **Siri Shortcuts**: Say "Hey Siri, add to daily list [reminder]" for hands-free input  
✅ **Manual Input**: Type reminders directly into the app  
✅ **Local Storage**: All data stored locally using Core Data (no cloud dependency)  
✅ **Daily Notifications**: Configurable daily reminders (default: 9 AM)  
✅ **Check/Uncheck**: Mark reminders as complete or incomplete  
✅ **Delete**: Remove reminders you no longer need  
✅ **Privacy First**: No external servers, all data stays on your device  

## Requirements

- iOS 17.0+
- Xcode 15.0+
- iPhone (for sideloading)
- Apple Developer Account (free tier works)

## Setup Instructions

### 1. Open in Xcode
1. Double-click `DailyListReminder.xcodeproj` to open in Xcode
2. Make sure you have Xcode 15+ installed

### 2. Configure Code Signing
1. Select the project in the navigator
2. Under "Signing & Capabilities", select your Apple ID team
3. Change the Bundle Identifier to something unique (e.g., `com.yourname.dailylistreminder`)

### 3. Enable Required Capabilities
The project already includes the necessary capabilities, but verify these are enabled:
- **App Intents** (for Siri Shortcuts)
- **Push Notifications** (for daily reminders)

### 4. Build and Run
1. Connect your iPhone via USB
2. Select your device as the target
3. Click the Play button to build and install

### 5. Grant Permissions
When you first run the app, grant these permissions:
- **Microphone Access** (for voice input)
- **Speech Recognition** (for converting speech to text)
- **Notifications** (for daily reminders)

### 6. Set Up Siri Shortcuts
1. After installing, go to iOS Settings → Siri & Search
2. Look for "Daily List Reminder" and enable "Use with Siri"
3. You can now say "Hey Siri, add to daily list [your reminder]"

## Usage

### Adding Reminders
- **Text**: Type in the text field and tap + or press Enter
- **Voice**: Tap "Voice Add", speak your reminder, tap "Stop Listening"
- **Siri**: Say "Hey Siri, add to daily list buy groceries"

### Managing Reminders
- **Complete**: Tap the circle next to a reminder to mark it done
- **Delete**: Swipe left on a reminder and tap Delete
- **View Time**: Each reminder shows when it was created

### Daily Notifications
- Receive a daily notification at 9 AM (configurable in future versions)
- Tap the notification to open the app and review your list

## File Structure

```
DailyListReminder/
├── DailyListReminderApp.swift    # Main app entry point & notifications
├── ContentView.swift             # Main UI and reminder list
├── SpeechRecognizer.swift        # Voice input handling
├── AppIntents.swift              # Siri Shortcuts integration
├── Persistence.swift             # Core Data setup
├── DataModel.xcdatamodeld/       # Core Data model
└── Info.plist                    # App configuration & permissions
```

## Customization

### Change Notification Time
Edit `DailyListReminderApp.swift`, find `scheduleDailyNotification()`, and modify:
```swift
dateComponents.hour = 8  // Change from 9 to 8 AM
```

### Modify Siri Phrases
Edit `AppIntents.swift` to add more trigger phrases:
```swift
phrases: [
    "Add to daily list \(\.$reminderText)",
    "Add \(\.$reminderText) to my daily list", 
    "Remind me to \(\.$reminderText)",
    "Put \(\.$reminderText) on my list"  // Add custom phrases
]
```

## Privacy & Security

- **100% Local**: No data leaves your device
- **No Analytics**: No tracking or data collection
- **No Network**: Works completely offline
- **Voice Processing**: All speech recognition happens on-device

## Troubleshooting

### Siri Not Working
1. Check iOS Settings → Siri & Search → Daily List Reminder is enabled
2. Try saying the exact phrase: "Add to daily list [your reminder]"
3. Make sure Siri language matches your speech recognition settings

### Voice Input Not Working
1. Grant Microphone permission in iOS Settings → Privacy → Microphone
2. Grant Speech Recognition permission in iOS Settings → Privacy → Speech Recognition
3. Ensure you're in a quiet environment

### Notifications Not Appearing
1. Grant Notification permission in iOS Settings → Notifications → Daily List Reminder
2. Check that "Allow Notifications" is enabled
3. Verify the notification time hasn't passed for today

## Future Enhancements

Planned features for future versions:
- iCloud sync across devices
- Home screen widgets
- Lock screen widgets  
- Configurable notification times
- Export to Notes/Files
- Categories and tags
- Voice-controlled completion ("Hey Siri, mark groceries as done")

---

**Note**: This app is designed for personal use and sideloading. It's not intended for App Store distribution.
