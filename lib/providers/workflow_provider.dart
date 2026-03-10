import 'package:flutter/foundation.dart';
import '../models/workflow_models.dart';

class WorkflowProvider extends ChangeNotifier {
  WorkflowProject? _currentProject;
  final List<WorkflowProject> _projects = [];
  bool _isLoading = false;
  String? _error;

  WorkflowProject? get currentProject => _currentProject;
  List<WorkflowProject> get projects => _projects;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void createNewProject(String name) {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newProject = WorkflowProject(
        name: name,
        steps: [
          WorkflowStep(
            type: StepType.videoSelection,
            title: 'Select Videos',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.heygen,
            title: 'Send to HeyGen',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.translation,
            title: 'Translate to Hindi',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.translationCorrection,
            title: 'Correct Translation',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.rendering,
            title: 'Render in HeyGen',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.videoEditing,
            title: 'Edit Rendered Video',
            status: StepStatus.pending,
          ),
          WorkflowStep(
            type: StepType.youtubeUpload,
            title: 'Upload to YouTube',
            status: StepStatus.pending,
          ),
        ],
      );

      _currentProject = newProject;
      _projects.add(newProject);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectProject(WorkflowProject project) {
    _currentProject = project;
    notifyListeners();
  }

  void updateStepStatus(String stepId, StepStatus status) {
    if (_currentProject != null) {
      final updatedSteps = _currentProject!.steps.map((step) {
        if (step.id == stepId) {
          return step.copyWith(
            status: status,
            completedAt: status == StepStatus.completed ? DateTime.now() : null,
          );
        }
        return step;
      }).toList();

      _currentProject = _currentProject!.copyWith(steps: updatedSteps);
      notifyListeners();
    }
  }

  void updateStepData(String stepId, Map<String, dynamic> data) {
    if (_currentProject != null) {
      final updatedSteps = _currentProject!.steps.map((step) {
        if (step.id == stepId) {
          return step.copyWith(
            data: {...step.data, ...data},
          );
        }
        return step;
      }).toList();

      _currentProject = _currentProject!.copyWith(steps: updatedSteps);
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void deleteProject(String projectId) {
    _projects.removeWhere((p) => p.id == projectId);
    if (_currentProject?.id == projectId) {
      _currentProject = null;
    }
    notifyListeners();
  }
}


