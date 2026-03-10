# 🎬 Video Translation Workflow - Visual Architecture

## Workflow Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    VIDEO TRANSLATION WORKFLOW APP               │
│                      (7-Step Complete Flow)                      │
└─────────────────────────────────────────────────────────────────┘

                          HOME SCREEN
                              │
                ┌─────────────┴─────────────┐
                │                           │
          NEW PROJECT              PROJECT DASHBOARD
                │                           │
                └─────────────┬─────────────┘
                              │
                    WORKFLOW TIMELINE VIEW
                    (All 7 Steps Visible)
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
   [STEP 1]             [STEP 2]              [STEP 3]
   Video                HeyGen              Translate
   Selection            Upload              to Hindi
        │                     │                     │
        └─────────────────────┼─────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
   [STEP 4]             [STEP 5]              [STEP 6]
   Correct            Rendering              Editing
   Translations       HeyGen                Video
        │                     │                     │
        └─────────────────────┼─────────────────────┘
                              │
                         [STEP 7]
                        YouTube
                         Upload
                              │
                          ✅ COMPLETE
                        (Workflow Done!)
```

## Data Flow Architecture

```
┌──────────────────────────────────────┐
│        WorkflowProvider              │
│    (Central State Management)        │
├──────────────────────────────────────┤
│                                      │
│  Properties:                         │
│  • _currentProject                   │
│  • _projects[]                       │
│  • _isLoading                        │
│  • _error                            │
│                                      │
│  Methods:                            │
│  • createNewProject()                │
│  • selectProject()                   │
│  • updateStepStatus()                │
│  • updateStepData()                  │
│  • deleteProject()                   │
│  • clearError()                      │
│                                      │
└──────────────────────────────────────┘
             │
    ┌────────┴────────┐
    │                 │
    ▼                 ▼
┌──────────────┐  ┌──────────────┐
│ UI Screens   │  │ Model Data   │
│              │  │              │
│ Home         │  │ Project      │
│ Workflow     │  │ Step         │
│ Step 1-7     │  │ Video        │
│              │  │ Translation  │
│ (Consumers)  │  │ RenderedVideo│
└──────────────┘  └──────────────┘
```

## State Flow Diagram

```
USER ACTION
    │
    ▼
┌─────────────────┐
│ UI Event        │ (e.g., "Complete Step" button)
└────────┬────────┘
         │
         ▼
┌─────────────────────────────────┐
│ Provider Method                 │ (e.g., updateStepStatus())
│ • updateStepStatus()            │
│ • updateStepData()              │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│ State Update                    │
│ • Current project modified      │
│ • New step values set           │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│ notifyListeners()               │
│ (Signal UI to rebuild)          │
└────────┬────────────────────────┘
         │
         ▼
┌─────────────────────────────────┐
│ UI Rebuild                      │
│ • Consumer rebuilds             │
│ • UI shows new data             │
└─────────────────────────────────┘
```

## Screen Hierarchy

```
MyApp
  │
  ├─ MaterialApp
  │   │
  │   └─ MultiProvider (WorkflowProvider)
  │       │
  │       └─ HomeScreen
  │           │
  │           ├─ ProjectCard (List)
  │           │
  │           └─ CreateProjectDialog
  │               │
  │               └─ WorkflowScreen
  │                   │
  │                   ├─ StepCard (List x 7)
  │                   │   │
  │                   │   └─ OnTap Navigation
  │                   │       │
  │                   │       ├─ VideoSelectionScreen
  │                   │       ├─ HeyGenScreen
  │                   │       ├─ TranslationScreen
  │                   │       ├─ TranslationCorrectionScreen
  │                   │       ├─ RenderingScreen
  │                   │       ├─ VideoEditingScreen
  │                   │       └─ YouTubeUploadScreen
```

## Step-by-Step Data Flow

```
STEP 1: VIDEO SELECTION
────────────────────────
User adds videos
      │
      ▼
Create VideoItem objects
      │
      ▼
Store in WorkflowProvider
      │
      ▼
Update Step 1 status to COMPLETED
      │
      ▼
Store metadata (video count, duration)


STEP 2: HEYGEN UPLOAD
──────────────────────
Retrieve videos from provider
      │
      ▼
Simulate/Real API call to HeyGen
      │
      ▼
Track progress (0-100%)
      │
      ▼
Update Step 2 status
      │
      ▼
Store upload metadata


STEP 3: TRANSLATION
────────────────────
Get videos from provider
      │
      ▼
Extract text for translation
      │
      ▼
Translate to Hindi (Mock/Real)
      │
      ▼
Create TranslationItem objects
      │
      ▼
Update Step 3 status
      │
      ▼
Store translations in provider


STEP 4: CORRECTION
───────────────────
Retrieve translations
      │
      ▼
Display for review
      │
      ▼
User edits translations
      │
      ▼
Update TranslationItem.translatedText
      │
      ▼
Confirm and save
      │
      ▼
Update Step 4 status


STEP 5: RENDERING
──────────────────
Get corrected translations
      │
      ▼
Send to HeyGen API
      │
      ▼
Monitor rendering progress
      │
      ▼
Create RenderedVideo objects
      │
      ▼
Update Step 5 status
      │
      ▼
Store rendered video paths


STEP 6: EDITING
────────────────
Get rendered videos
      │
      ▼
Display editing tools
      │
      ▼
User applies edits (Mock)
      │
      ▼
Update UI with changes
      │
      ▼
Prepare for upload
      │
      ▼
Update Step 6 status


STEP 7: YOUTUBE UPLOAD
───────────────────────
Authenticate with YouTube
      │
      ▼
Get upload settings from UI
      │
      ▼
Select videos to upload
      │
      ▼
Call YouTube API
      │
      ▼
Track upload progress
      │
      ▼
Get video URLs
      │
      ▼
Display success
      │
      ▼
Update Step 7 status to COMPLETED
      │
      ▼
WORKFLOW COMPLETE! ✅
```

## Component Relationships

```
┌─────────────────────────────────────────────────────────┐
│                  WORKFLOW PROVIDER                      │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌───────────────────────────────────────────────────┐ │
│  │         WorkflowProject (Current)                 │ │
│  ├───────────────────────────────────────────────────┤ │
│  │                                                   │ │
│  │  ┌──────────────────────────────────────────────┐ │ │
│  │  │         WorkflowStep 1: Video Selection      │ │ │
│  │  │  Status: Completed                           │ │ │
│  │  │  Data: {videoCount: 3, totalDuration: 390}  │ │ │
│  │  └──────────────────────────────────────────────┘ │ │
│  │                                                   │ │
│  │  ┌──────────────────────────────────────────────┐ │ │
│  │  │         WorkflowStep 2: HeyGen               │ │ │
│  │  │  Status: Completed                           │ │ │
│  │  │  Data: {uploadedVideos: 3}                  │ │ │
│  │  └──────────────────────────────────────────────┘ │ │
│  │                                                   │ │
│  │  ┌──────────────────────────────────────────────┐ │ │
│  │  │         WorkflowStep 3: Translation          │ │ │
│  │  │  Status: Completed                           │ │ │
│  │  │  Data: {translatedTexts: 3}                 │ │ │
│  │  │                                               │ │ │
│  │  │  ┌────────────────────────────────────────┐  │ │ │
│  │  │  │  TranslationItem 1                     │  │ │ │
│  │  │  │  Original: "Hello..."                  │  │ │ │
│  │  │  │  Translated: "नमस्ते..."               │  │ │ │
│  │  │  └────────────────────────────────────────┘  │ │ │
│  │  │                                               │ │ │
│  │  │  ┌────────────────────────────────────────┐  │ │ │
│  │  │  │  TranslationItem 2                     │  │ │ │
│  │  │  │  Original: "Thank you..."              │  │ │ │
│  │  │  │  Translated: "धन्यवाद..."              │  │ │ │
│  │  │  └────────────────────────────────────────┘  │ │ │
│  │  └──────────────────────────────────────────────┘ │ │
│  │                                                   │ │
│  │  ... (Steps 4-7 similar structure)              │ │
│  │                                                   │ │
│  └───────────────────────────────────────────────────┘ │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

## UI Widget Tree (Home Screen)

```
Scaffold
├── AppBar
│   └── Title: "Video Translation Workflow"
│
└── SingleChildScrollView
    └── Padding
        └── Column
            ├── Card
            │   └── Column
            │       ├── Text: "Welcome"
            │       ├── Text: "Description"
            │       └── ElevatedButton: "Create New Project"
            │
            ├── SizedBox
            │
            ├── Text: "Workflow Steps"
            │
            ├── SingleChildScrollView (Horizontal)
            │   └── Row
            │       ├── Card (Step 1)
            │       ├── Card (Step 2)
            │       ├── Card (Step 3)
            │       ├── Card (Step 4)
            │       ├── Card (Step 5)
            │       ├── Card (Step 6)
            │       └── Card (Step 7)
            │
            ├── SizedBox
            │
            ├── Text: "Your Projects"
            │
            └── ListView.builder
                └── ProjectCard (repeating for each project)
                    ├── Title
                    ├── Progress text
                    ├── LinearProgressIndicator
                    ├── Created date
                    └── Edit/Delete buttons
```

## Status Indicator Colors

```
┌──────────────────────┬──────────┬─────────────┐
│  Status              │  Color   │  Icon       │
├──────────────────────┼──────────┼─────────────┤
│  Pending             │  Grey    │  ◯ Circle   │
│  In Progress         │  Blue    │  ⏳ Hourglass │
│  Completed           │  Green   │  ✓ Check    │
│  Failed              │  Red     │  ✕ Error    │
│  Correcting          │  Orange  │  🔧 Build   │
└──────────────────────┴──────────┴─────────────┘
```

## File Organization

```
lib/
│
├── main.dart ─────────────────► App Setup
│                               MyApp → HomeScreen
│
├── models/
│   └── workflow_models.dart ─► Domain Objects
│       ├── WorkflowProject
│       ├── WorkflowStep
│       ├── VideoItem
│       ├── TranslationItem
│       ├── RenderedVideo
│       ├── StepType (enum)
│       └── StepStatus (enum)
│
├── providers/
│   └── workflow_provider.dart ► State Management
│       └── WorkflowProvider
│           ├── createNewProject()
│           ├── updateStepStatus()
│           └── updateStepData()
│
└── screens/
    ├── home_screen.dart ──────► Dashboard
    ├── workflow_screen.dart ──► Timeline
    └── steps/ ────────────────► 7 Steps
        ├── video_selection_screen.dart
        ├── heygen_screen.dart
        ├── translation_screen.dart
        ├── translation_correction_screen.dart
        ├── rendering_screen.dart
        ├── video_editing_screen.dart
        └── youtube_upload_screen.dart
```

---

**Architecture Pattern**: MVVM  
**State Management**: Provider  
**UI Framework**: Material Design 3  
**All 7 Steps**: Fully Implemented ✅


