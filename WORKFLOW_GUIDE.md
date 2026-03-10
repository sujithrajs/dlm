# Video Translation Workflow App

A comprehensive Flutter application designed to manage the complete workflow of translating videos to Hindi and uploading them to YouTube. This app demonstrates a structured workflow management system with 7 integrated steps.

## 🎯 Purpose

This application showcases a **professional video translation and distribution workflow**, enabling users to:
- Select videos for translation
- Send videos to HeyGen for processing
- Automatically translate content to Hindi
- Review and correct translations
- Render translated videos in HeyGen
- Edit rendered videos
- Upload final videos to YouTube

## 📱 Features

### 1. **Home Screen**
- Welcome dashboard with workflow overview
- Project management (create, view, delete projects)
- Visual representation of all 7 workflow steps
- Progress tracking for ongoing projects

### 2. **Workflow Management**
- 7-step structured workflow process
- Visual timeline showing step progression
- Status tracking (Pending, In Progress, Completed, Failed, Correcting)
- Real-time progress updates
- Step-by-step navigation

### 3. **Core Workflow Steps**

#### Step 1: Video Selection
- Browse and select videos from device
- Add multiple videos to workflow
- Display video metadata (name, duration)
- Manage selected videos (add/remove)

#### Step 2: HeyGen Integration
- Upload selected videos to HeyGen API
- Configure HeyGen settings (API key, quality, avatar)
- Track upload progress with visual indicators
- Monitor processing status for each video

#### Step 3: Automatic Translation
- Translate video content to Hindi automatically
- Display original and translated text side-by-side
- Use AI-powered translation services
- Handle batch translations efficiently

#### Step 4: Translation Correction
- Review all automatic translations
- Edit and correct translations as needed
- Ensure quality and accuracy of translations
- Make corrections before rendering

#### Step 5: Video Rendering
- Send corrected translations to HeyGen
- Render videos with Hindi translations
- Track rendering progress in real-time
- Display rendered video status (Queued, Rendering, Completed)

#### Step 6: Video Editing
- Edit rendered videos with professional tools
- Available tools: Trim, Crop, Watermark, Subtitles, Speed Adjustment, Filters
- Select videos for editing
- Preview edited content
- Prepare final videos for upload

#### Step 7: YouTube Upload
- Connect YouTube account securely
- Configure upload settings:
  - Video title and description
  - Tags and keywords
  - Visibility (Public, Private, Unlisted)
  - Comment and rating settings
- Select videos for upload
- Track upload progress
- View uploaded video links

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                          # App entry point
├── models/
│   └── workflow_models.dart          # Data models (Project, Step, Video, etc.)
├── providers/
│   └── workflow_provider.dart        # State management with Provider
├── screens/
│   ├── home_screen.dart              # Home/Dashboard
│   ├── workflow_screen.dart          # Workflow timeline
│   └── steps/
│       ├── video_selection_screen.dart
│       ├── heygen_screen.dart
│       ├── translation_screen.dart
│       ├── translation_correction_screen.dart
│       ├── rendering_screen.dart
│       ├── video_editing_screen.dart
│       └── youtube_upload_screen.dart
```

### Data Models

#### `WorkflowProject`
- Unique project ID
- Project name
- Creation timestamp
- List of workflow steps

#### `WorkflowStep`
- Step type (7 different types)
- Step status (Pending, In Progress, Completed, Failed, Correcting)
- Step data (metadata for the step)
- Completion timestamp

#### `VideoItem`
- Video ID and name
- File path
- Duration in seconds
- Added timestamp

#### `TranslationItem`
- Original text
- Translated text (Hindi)
- Language specification
- Translation timestamp

#### `RenderedVideo`
- Project reference
- Output path
- Duration
- Rendering timestamp

### State Management

Uses **Provider** package for state management:
- `WorkflowProvider`: Manages current project and all workflow steps
- Real-time updates across the app
- Efficient state propagation

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (v3.11.1 or higher)
- Dart SDK
- Android Studio or Xcode (for device testing)

### Installation

1. **Clone or navigate to project**
   ```bash
   cd DLM
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android
   flutter run -d android
   
   # For iOS
   flutter run -d ios
   
   # For Web
   flutter run -d chrome
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter: sdk: flutter
  cupertino_icons: ^1.0.8
  image_picker: ^1.0.4              # Video/file selection
  video_player: ^2.8.1              # Video playback
  file_picker: ^6.1.1               # File selection
  http: ^1.1.0                      # API calls
  uuid: ^4.0.0                      # Unique IDs
  intl: ^0.19.0                     # Internationalization
  provider: ^6.1.0                  # State management
  google_sign_in: ^6.2.0            # YouTube authentication
```

## 🔧 Configuration

### HeyGen API Setup
1. Get your API key from [HeyGen Dashboard](https://heygen.com)
2. In Step 2 (HeyGen), enter your API key
3. Select desired avatar and video quality

### YouTube Integration
1. Configure Google Sign-In credentials
2. Authenticate your YouTube account in Step 7
3. Configure upload settings (title, description, visibility)

## 📊 Workflow Flow Diagram

```
[Home] 
  ↓
[Create Project]
  ↓
[Step 1: Video Selection]
  ↓
[Step 2: HeyGen Upload]
  ↓
[Step 3: Translate to Hindi]
  ↓
[Step 4: Review & Correct]
  ↓
[Step 5: Render Videos]
  ↓
[Step 6: Edit Videos]
  ↓
[Step 7: Upload to YouTube]
  ↓
[Workflow Complete ✓]
```

## 💡 Key Features

- **Project Management**: Create, track, and manage multiple projects
- **Progress Tracking**: Visual progress indicators for each step
- **Status Management**: Track each step's completion status
- **Data Persistence**: Project data and translations are stored
- **Real-time Updates**: Reactive UI updates with state changes
- **Error Handling**: Comprehensive error messages and recovery
- **User-Friendly UI**: Intuitive navigation and clear instructions

## 🎨 UI Components

- **Cards**: Display step information and actions
- **Linear Progress Indicators**: Show upload and rendering progress
- **Dialog Boxes**: Modal interactions for configuration
- **Timeline View**: Visual representation of workflow steps
- **Status Indicators**: Color-coded status badges
- **Action Buttons**: Clear call-to-action buttons throughout

## 🔐 Security Considerations

- API keys are configured in-app (in production, use secure storage)
- YouTube OAuth 2.0 authentication
- File access restrictions
- Secure data handling

## 🧪 Testing

The app includes mock data for testing workflow without actual HeyGen/YouTube APIs:

1. **Video Selection**: Mock video samples provided
2. **HeyGen**: Simulated upload progress (0-100%)
3. **Translation**: Pre-populated translation samples
4. **Rendering**: Simulated rendering progress
5. **YouTube**: Simulated upload with mock links

## 📚 Usage Example

1. **Launch App** → View dashboard
2. **Create Project** → Enter project name
3. **Add Videos** → Select from device
4. **Configure HeyGen** → Enter API key
5. **Translate** → Auto-translate or review
6. **Correct Translations** → Edit as needed
7. **Render** → Generate final videos
8. **Edit** → Apply effects and adjustments
9. **Upload** → Connect YouTube and upload
10. **Complete** → Workflow finished ✓

## 🔄 State Flow

```
WorkflowProvider (State Management)
    ↓
Creates Projects & Steps
    ↓
Updates Step Status
    ↓
Notifies All Listeners
    ↓
UI Rebuilds with New Data
```

## 📈 Future Enhancements

- Database integration for persistent storage
- Real HeyGen API integration
- Real YouTube API integration
- Multiple language support (not just Hindi)
- Video preview functionality
- Batch processing optimization
- Analytics and reporting dashboard
- Webhook support for background tasks
- Cloud storage integration

## 🛠️ Troubleshooting

### App won't start
- Run `flutter clean` and `flutter pub get`
- Check Flutter version matches requirements

### Errors during analysis
- Run `flutter analyze` to see detailed errors
- Update dependencies: `flutter pub upgrade`

### State not updating
- Ensure widgets are wrapped with `Consumer<WorkflowProvider>`
- Check that `Provider` is properly initialized in `main.dart`

## 📝 Notes

- This is a **demonstration app** showing workflow architecture
- Mock data is used for API integration simulation
- All steps can be navigated sequentially or accessed directly
- Progress is tracked but not persisted across app restarts (without database)

## 🤝 Contributing

Feel free to extend this app with:
- Real API integrations
- Database storage
- Additional features
- UI/UX improvements

## 📄 License

This project is provided as-is for educational and demonstration purposes.

## 👨‍💻 Author

Created as a comprehensive workflow management demonstration app for video translation and distribution.

---

**Last Updated**: March 10, 2026
**Version**: 1.0.0

