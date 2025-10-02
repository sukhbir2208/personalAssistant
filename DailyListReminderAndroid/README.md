# Daily List Reminder - Android App

A private Android application that allows you to capture daily reminders via **voice or text input**, store them locally, and review them in a simple checklist view. The app supports **hands-free addition** of reminders through **Google Assistant** voice commands.

## 🎯 Features

✅ **Voice Input**: Tap "Voice Add" to record reminders using speech-to-text  
✅ **Google Assistant Integration**: Say "OK Google, add to daily list [reminder]"  
✅ **Manual Input**: Type reminders directly into the app  
✅ **Local Storage**: All data stored locally using Room Database (no cloud dependency)  
✅ **Daily Notifications**: Configurable daily reminders (default: 9 AM)  
✅ **Check/Uncheck**: Mark reminders as complete or incomplete  
✅ **Delete**: Remove reminders you no longer need  
✅ **Privacy First**: No external servers, all data stays on your device  
✅ **Modern UI**: Built with Jetpack Compose and Material Design 3

## 📱 Requirements

- **Android 7.0 (API 24)** or higher
- **Android Studio** Hedgehog (2023.1.1) or newer
- **Microphone access** for voice input
- **Notification permissions** for daily reminders

## 🚀 Setup Instructions (Windows)

### 1. Install Android Studio
1. Download [Android Studio](https://developer.android.com/studio)
2. Install with default settings
3. Open Android Studio and complete the setup wizard

### 2. Open the Project
1. In Android Studio: **File → Open**
2. Navigate to `DailyListReminderAndroid` folder
3. Click **OK** and wait for Gradle sync

### 3. Set Up Your Device

#### Option A: Physical Android Phone (Recommended)
1. Enable **Developer Options**:
   - Settings → About Phone → Tap "Build Number" 7 times
2. Enable **USB Debugging**:
   - Settings → Developer Options → USB Debugging
3. Connect phone via USB cable
4. Allow USB debugging when prompted

#### Option B: Android Emulator
1. In Android Studio: **Tools → AVD Manager**
2. Create new virtual device (Pixel 6 recommended)
3. Choose system image (API 30+ recommended)
4. Start the emulator

### 4. Build and Install
1. Select your device/emulator in the dropdown
2. Click the **Run** button (▶️) or press **Shift+F10**
3. App will build and install automatically

### 5. Grant Permissions
When you first run the app, grant these permissions:
- **🎤 Microphone Access** (for voice input)
- **🔔 Notifications** (for daily reminders)

## 📖 How to Use

### Adding Reminders
- **✍️ Text Input**: Type in the text field and tap the **+** button
- **🎤 Voice Input**: Tap "Voice Add", speak your reminder, then tap when done
- **🗣️ Google Assistant**: Say "OK Google, open Daily List Reminder" then use voice input

### Managing Reminders
- **✅ Complete**: Tap the circle next to a reminder to mark it done
- **🗑️ Delete**: Tap the red delete icon to remove
- **📅 View Details**: Each reminder shows creation time

### Daily Notifications
- Receive notifications at 9 AM daily (customizable)
- Tap notification to open the app

## 🛠️ Customization

### Change Notification Time
Edit `NotificationScheduler.kt`, find this line:
```kotlin
set(Calendar.HOUR_OF_DAY, 9) // Change from 9 to your preferred hour
```

### Modify App Colors
Edit colors in `app/src/main/java/com/personal/dailylistreminder/ui/theme/Color.kt`

## 📁 Project Structure

```
DailyListReminderAndroid/
├── app/
│   ├── build.gradle                    # App dependencies
│   └── src/main/
│       ├── AndroidManifest.xml         # App permissions & configuration
│       ├── java/com/personal/dailylistreminder/
│       │   ├── MainActivity.kt         # Main UI and app entry point
│       │   ├── Database.kt             # Room database setup
│       │   ├── ReminderViewModel.kt    # Data management logic
│       │   ├── NotificationScheduler.kt # Daily notification handling
│       │   ├── VoiceCommandReceiver.kt # Google Assistant integration
│       │   └── ui/theme/              # App theming and colors
│       └── res/
│           ├── values/strings.xml      # App text resources
│           └── values/themes.xml       # App theme configuration
├── build.gradle                       # Project-level build configuration
└── settings.gradle                    # Project settings
```

## 🔧 Development Commands (Windows)

### Build the App
```powershell
cd "c:\Users\Saina\personalAssistant\personalAssistant\DailyListReminderAndroid"
.\gradlew assembleDebug
```

### Install on Connected Device
```powershell
.\gradlew installDebug
```

### Clean Build
```powershell
.\gradlew clean
```

## 🎤 Google Assistant Integration

### Set Up Voice Commands
1. Open Google Assistant
2. Say: "Talk to Daily List Reminder"
3. The app will be registered for voice commands
4. You can then say things like:
   - "Add buy groceries to my daily list"
   - "Remind me to call mom"

## 🔒 Privacy & Security

- **🏠 100% Local**: No data leaves your device
- **🚫 No Analytics**: No tracking or data collection
- **📶 Offline Ready**: Works completely without internet
- **🎤 On-Device Speech**: All voice recognition happens locally

## ❓ Troubleshooting

### App Won't Build
1. **Update Android Studio**: Help → Check for Updates
2. **Clean Project**: Build → Clean Project → Rebuild
3. **Sync Gradle**: File → Sync Project with Gradle Files

### Voice Input Not Working
1. Grant microphone permission in app settings
2. Check device microphone isn't muted
3. Test with other voice apps to verify microphone works

### Notifications Not Appearing
1. Grant notification permission in app settings
2. Check "Do Not Disturb" mode is off
3. Verify notification time hasn't passed for today

### Can't Install on Device
1. Enable "Unknown Sources" in device settings
2. Check USB debugging is enabled
3. Try different USB cable/port

## 🔄 Building Release APK (For Distribution)

To create an APK file you can share:

1. In Android Studio: **Build → Generate Signed Bundle/APK**
2. Choose **APK** → **Next**
3. Create new keystore or use existing
4. Select **release** build variant
5. Click **Finish**

The APK will be in `app/release/` folder.

## 🚀 Future Enhancements

Planned features:
- ☁️ Google Drive backup/sync
- 🏠 Home screen widget
- 🔒 Lock screen widget
- ⏰ Custom notification times
- 📤 Export to other apps
- 🏷️ Categories and tags
- 🎨 Themes and customization

---

**Perfect for Windows users who want a private, offline reminder app on their Android phone!** 

No iOS/Mac required - everything builds and runs on your Windows machine with Android Studio.
