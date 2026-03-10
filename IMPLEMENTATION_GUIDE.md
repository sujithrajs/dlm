# Technical Implementation Guide

## Video Translation Workflow - Implementation Details

### 1. Architecture Overview

The app follows **MVVM (Model-View-ViewModel)** pattern with **Provider** for state management:

```
UI Layer (Screens)
       ↓
Provider Layer (State Management)
       ↓
Business Logic Layer (Models & Services)
```

### 2. Step-by-Step Implementation Details

#### **Step 1: Video Selection**

**File**: `lib/screens/steps/video_selection_screen.dart`

**Key Components**:
- `VideoItem` model with metadata
- File picker integration (ready for real implementation)
- Video list management with add/remove functionality

**Real-World Implementation**:
```dart
// Replace mock video selection with real file picker
import 'package:file_picker/file_picker.dart';

Future<void> _selectVideoFromDevice() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.video,
  );
  
  if (result != null) {
    final file = result.files.first;
    // Extract duration using video_player
    // Add to selectedVideos list
  }
}
```

#### **Step 2: HeyGen Integration**

**File**: `lib/screens/steps/heygen_screen.dart`

**API Integration Points**:
```dart
// Real HeyGen API call
Future<void> uploadToHeyGen(List<VideoItem> videos) async {
  const String heygenApiKey = 'YOUR_API_KEY';
  const String heygenUrl = 'https://api.heygen.com/v1/video/upload';
  
  for (var video in videos) {
    final request = http.MultipartRequest('POST', Uri.parse(heygenUrl))
      ..headers['X-API-Key'] = heygenApiKey
      ..files.add(await http.MultipartFile.fromPath(
        'video',
        video.path,
      ));
    
    final response = await request.send();
    // Handle response
  }
}
```

**Configuration Options**:
- API Key management
- Avatar selection
- Video quality settings
- Processing preferences

#### **Step 3: Translation to Hindi**

**File**: `lib/screens/steps/translation_screen.dart`

**Translation Service Integration**:
```dart
// Using Google Translate API (or similar service)
Future<String> translateToHindi(String text) async {
  // Implementation with translation API
  // Returns Hindi translation
}

// Batch translation
Future<List<TranslationItem>> batchTranslate(
  List<String> texts,
) async {
  return Future.wait(
    texts.map((text) => translateToHindi(text))
        .map((future) => future.then((translated) {
              // Create TranslationItem
            })),
  );
}
```

**Supported Languages**: Currently Hindi, easily extendable to other languages

#### **Step 4: Translation Correction**

**File**: `lib/screens/steps/translation_correction_screen.dart`

**Features**:
- In-app text editing
- Save corrected translations
- Validation before proceeding

**Implementation Pattern**:
```dart
void updateTranslation(String translationId, String correctedText) {
  // Update in provider
  workflowProvider.updateStepData(stepId, {
    'translations': [
      // Updated translations
    ],
  });
}
```

#### **Step 5: HeyGen Rendering**

**File**: `lib/screens/steps/rendering_screen.dart`

**Rendering Process**:
```dart
// Send corrected translations back to HeyGen for rendering
Future<void> renderWithTranslations(
  String projectId,
  List<TranslationItem> translations,
) async {
  // Call HeyGen rendering API
  // Monitor progress with webhooks or polling
  
  final response = await http.post(
    Uri.parse('https://api.heygen.com/v1/video/render'),
    headers: {'X-API-Key': apiKey},
    body: jsonEncode({
      'project_id': projectId,
      'translations': translations.map((t) => {
        'video_id': t.videoId,
        'text': t.translatedText,
        'language': t.language,
      }).toList(),
    }),
  );
}
```

#### **Step 6: Video Editing**

**File**: `lib/screens/steps/video_editing_screen.dart`

**Editing Tools Available**:
1. **Trim**: Cut video start/end
2. **Crop**: Adjust video frame
3. **Watermark**: Add branding
4. **Subtitles**: Add or modify captions
5. **Speed**: Adjust playback speed
6. **Filters**: Apply visual effects

**Real Implementation**:
```dart
// Using ffmpeg_kit_flutter for video processing
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';

Future<void> trimVideo(String inputPath, Duration start, Duration end) async {
  final outputPath = '${inputPath}_trimmed.mp4';
  final command = '-i $inputPath -ss ${start.inSeconds} '
      '-to ${end.inSeconds} -c copy $outputPath';
  
  final session = await FFmpegKit.execute(command);
  // Handle result
}
```

#### **Step 7: YouTube Upload**

**File**: `lib/screens/steps/youtube_upload_screen.dart`

**YouTube Integration**:
```dart
// Using youtube_explode_dart and google_sign_in
import 'package:youtube_explode_dart/youtube_explode.dart';
import 'package:google_sign_in/google_sign_in.dart';

final googleSignIn = GoogleSignIn(scopes: [
  'https://www.googleapis.com/auth/youtube.upload',
]);

Future<void> authenticateAndUpload(File videoFile) async {
  final googleUser = await googleSignIn.signIn();
  final auth = await googleUser?.authentication;
  
  // Use YouTube Data API v3 to upload
  // References: https://developers.google.com/youtube/v3/guides/uploading_a_video
}
```

### 3. Data Flow with Provider

**Creating a Project**:
```dart
// In UI
context.read<WorkflowProvider>().createNewProject('My Project');

// In Provider
void createNewProject(String name) {
  final newProject = WorkflowProject(
    name: name,
    steps: _initializeSteps(),
  );
  _projects.add(newProject);
  _currentProject = newProject;
  notifyListeners(); // Rebuild UI
}
```

**Updating Step Status**:
```dart
// From any step screen
context.read<WorkflowProvider>().updateStepStatus(
  stepId,
  StepStatus.completed,
);

// In Provider
void updateStepStatus(String stepId, StepStatus status) {
  final updatedSteps = _currentProject!.steps.map((step) {
    if (step.id == stepId) {
      return step.copyWith(status: status);
    }
    return step;
  }).toList();
  
  _currentProject = _currentProject!.copyWith(steps: updatedSteps);
  notifyListeners();
}
```

### 4. Error Handling Pattern

```dart
// In Provider
void updateStepStatus(String stepId, StepStatus status) {
  _isLoading = true;
  _error = null;
  notifyListeners();
  
  try {
    // Do work
    _error = null;
  } catch (e) {
    _error = e.toString();
    // Optionally update step status to failed
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

// In UI
Consumer<WorkflowProvider>(
  builder: (context, provider, _) {
    if (provider.error != null) {
      return ErrorWidget(message: provider.error!);
    }
    // Normal UI
  },
)
```

### 5. Mock Data for Testing

All steps use mock data that can be easily replaced with real API calls:

**Mock Video Selection**:
```dart
// Current: Mock videos in dialog
// Real: Use file_picker to select actual files
```

**Mock Translation**:
```dart
// Current: Hardcoded translations
// Real: Call translation API
```

**Mock Upload Progress**:
```dart
// Current: Simulated with Future.doWhile()
// Real: Monitor actual HTTP upload with StreamController
```

### 6. Configuration Management

**For Production**:
1. Move API keys to environment variables
2. Use secure storage for credentials
3. Implement certificate pinning
4. Add request/response logging
5. Implement rate limiting

**Example**:
```dart
// config/api_config.dart
class ApiConfig {
  static const String heygenApiKey = String.fromEnvironment('HEYGEN_API_KEY');
  static const String youtubeApiKey = String.fromEnvironment('YOUTUBE_API_KEY');
  
  // Add to app launch:
  // flutter run --dart-define=HEYGEN_API_KEY=xxxxx
}
```

### 7. Database Integration (Future)

**For Data Persistence**:
```dart
// Add dependency: sqflite or hive
import 'package:sqflite/sqflite.dart';

// Store projects in local database
Future<void> saveProject(WorkflowProject project) async {
  final db = await _getDatabase();
  await db.insert('projects', project.toJson());
}

// Retrieve projects on app launch
Future<List<WorkflowProject>> getProjects() async {
  final db = await _getDatabase();
  final maps = await db.query('projects');
  return maps.map((map) => WorkflowProject.fromJson(map)).toList();
}
```

### 8. Performance Optimization

**Current**:
- All data in memory (suitable for this demo)

**Optimizations for Production**:
```dart
// 1. Lazy loading of videos
ListView.builder() // Already implemented

// 2. Pagination for large lists
// 3. Image caching
// 4. Background task execution
// 5. Memory optimization for video handling
```

### 9. Testing Strategy

**Unit Tests** (models):
```dart
test('WorkflowProject creates steps correctly', () {
  final project = WorkflowProject(name: 'Test');
  expect(project.steps.length, equals(7));
  expect(project.steps.first.type, equals(StepType.videoSelection));
});
```

**Widget Tests** (UI):
```dart
testWidgets('HomeScreen displays welcome message', (tester) async {
  await tester.pumpWidget(const MyApp());
  expect(find.text('Welcome to Video Translation Workflow'), findsOneWidget);
});
```

**Integration Tests** (workflow):
```dart
testWidgets('Complete workflow flow', (tester) async {
  // Create project -> Select videos -> Translate -> ... -> Upload
});
```

### 10. Deployment Checklist

- [ ] Remove debug prints and logging
- [ ] Update version number in pubspec.yaml
- [ ] Generate app signing keys
- [ ] Test on multiple devices
- [ ] Optimize build size
- [ ] Configure analytics
- [ ] Set up crash reporting
- [ ] Create release build
- [ ] Upload to Play Store/App Store

---

## Quick Integration Reference

| Service | Status | File | Implementation |
|---------|--------|------|-----------------|
| Video Selection | Mock | video_selection_screen.dart | Use file_picker |
| HeyGen Upload | Mock | heygen_screen.dart | Use http + HeyGen API |
| Translation | Mock | translation_screen.dart | Use translation API |
| YouTube Upload | Mock | youtube_upload_screen.dart | Use youtube_explode |
| Video Editing | Mock | video_editing_screen.dart | Use ffmpeg_kit |


