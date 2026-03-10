import 'package:uuid/uuid.dart';

class WorkflowProject {
  final String id;
  final String name;
  final DateTime createdAt;
  final List<WorkflowStep> steps;

  WorkflowProject({
    String? id,
    required this.name,
    required this.steps,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  WorkflowProject copyWith({
    String? name,
    List<WorkflowStep>? steps,
  }) {
    return WorkflowProject(
      id: id,
      name: name ?? this.name,
      steps: steps ?? this.steps,
      createdAt: createdAt,
    );
  }
}

class WorkflowStep {
  final String id;
  final StepType type;
  final String title;
  final StepStatus status;
  final Map<String, dynamic> data;
  final DateTime? completedAt;

  WorkflowStep({
    String? id,
    required this.type,
    required this.title,
    this.status = StepStatus.pending,
    this.data = const {},
    this.completedAt,
  }) : id = id ?? const Uuid().v4();

  WorkflowStep copyWith({
    StepType? type,
    String? title,
    StepStatus? status,
    Map<String, dynamic>? data,
    DateTime? completedAt,
  }) {
    return WorkflowStep(
      id: id,
      type: type ?? this.type,
      title: title ?? this.title,
      status: status ?? this.status,
      data: data ?? this.data,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

enum StepType {
  videoSelection,
  heygen,
  translation,
  translationCorrection,
  rendering,
  videoEditing,
  youtubeUpload,
}

enum StepStatus {
  pending,
  inProgress,
  completed,
  failed,
  correcting,
}

class VideoItem {
  final String id;
  final String name;
  final String path;
  final DateTime addedAt;
  final int durationInSeconds;

  VideoItem({
    String? id,
    required this.name,
    required this.path,
    required this.durationInSeconds,
    DateTime? addedAt,
  })  : id = id ?? const Uuid().v4(),
        addedAt = addedAt ?? DateTime.now();
}

class TranslationItem {
  final String id;
  final String videoId;
  final String originalText;
  final String translatedText;
  final String language;
  final DateTime translatedAt;

  TranslationItem({
    String? id,
    required this.videoId,
    required this.originalText,
    required this.translatedText,
    this.language = 'hi',
    DateTime? translatedAt,
  })  : id = id ?? const Uuid().v4(),
        translatedAt = translatedAt ?? DateTime.now();

  TranslationItem copyWith({
    String? translatedText,
  }) {
    return TranslationItem(
      id: id,
      videoId: videoId,
      originalText: originalText,
      translatedText: translatedText ?? this.translatedText,
      language: language,
      translatedAt: translatedAt,
    );
  }
}

class RenderedVideo {
  final String id;
  final String projectId;
  final String outputPath;
  final DateTime renderedAt;
  final Duration duration;

  RenderedVideo({
    String? id,
    required this.projectId,
    required this.outputPath,
    required this.duration,
    DateTime? renderedAt,
  })  : id = id ?? const Uuid().v4(),
        renderedAt = renderedAt ?? DateTime.now();
}

