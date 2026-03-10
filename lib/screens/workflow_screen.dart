import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/workflow_models.dart';
import '../providers/workflow_provider.dart';
import 'steps/video_selection_screen.dart';
import 'steps/heygen_screen.dart';
import 'steps/translation_screen.dart';
import 'steps/translation_correction_screen.dart';
import 'steps/rendering_screen.dart';
import 'steps/video_editing_screen.dart';
import 'steps/youtube_upload_screen.dart';

class WorkflowScreen extends StatelessWidget {
  const WorkflowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workflow Steps'),
        elevation: 0,
      ),
      body: Consumer<WorkflowProvider>(
        builder: (context, workflowProvider, _) {
          final project = workflowProvider.currentProject;

          if (project == null) {
            return const Center(
              child: Text('No project selected'),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Project Header
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project.name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Created: ${project.createdAt.toString().split(' ')[0]}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Steps Timeline
                  Text(
                    'Workflow Steps',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: project.steps.length,
                    itemBuilder: (context, index) {
                      final step = project.steps[index];
                      final isLast = index == project.steps.length - 1;

                      return _buildStepCard(context, step, isLast, index);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStepCard(
    BuildContext context,
    WorkflowStep step,
    bool isLast,
    int index,
  ) {
    final Color statusColor = _getStatusColor(step.status);
    final IconData statusIcon = _getStatusIcon(step.status);

    return Column(
      children: [
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: statusColor, width: 2),
          ),
          child: InkWell(
            onTap: () => _navigateToStep(context, step),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: statusColor.withAlpha(51),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(statusIcon, color: statusColor),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Step ${index + 1}: ${step.title}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getStatusText(step.status),
                              style: TextStyle(
                                fontSize: 12,
                                color: statusColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: statusColor),
                    ],
                  ),
                  if (step.status == StepStatus.completed)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Text(
                        'Completed: ${step.completedAt?.toString().split(' ')[0]}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  if (step.data.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Wrap(
                        spacing: 8,
                        children: step.data.entries
                            .map((e) => Chip(
                                  label: Text(
                                    '${e.key}: ${e.value}',
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: SizedBox(
              height: 24,
              child: Center(
                child: Container(
                  width: 2,
                  height: 24,
                  color: Colors.grey[300],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _getStatusColor(StepStatus status) {
    switch (status) {
      case StepStatus.completed:
        return Colors.green;
      case StepStatus.inProgress:
        return Colors.blue;
      case StepStatus.failed:
        return Colors.red;
      case StepStatus.correcting:
        return Colors.orange;
      case StepStatus.pending:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(StepStatus status) {
    switch (status) {
      case StepStatus.completed:
        return Icons.check_circle;
      case StepStatus.inProgress:
        return Icons.hourglass_top;
      case StepStatus.failed:
        return Icons.error;
      case StepStatus.correcting:
        return Icons.build;
      case StepStatus.pending:
        return Icons.radio_button_unchecked;
    }
  }

  String _getStatusText(StepStatus status) {
    switch (status) {
      case StepStatus.completed:
        return 'Completed ✓';
      case StepStatus.inProgress:
        return 'In Progress...';
      case StepStatus.failed:
        return 'Failed';
      case StepStatus.correcting:
        return 'Correcting...';
      case StepStatus.pending:
        return 'Pending';
    }
  }

  void _navigateToStep(BuildContext context, WorkflowStep step) {
    Widget screen;

    switch (step.type) {
      case StepType.videoSelection:
        screen = const VideoSelectionScreen();
        break;
      case StepType.heygen:
        screen = const HeyGenScreen();
        break;
      case StepType.translation:
        screen = const TranslationScreen();
        break;
      case StepType.translationCorrection:
        screen = const TranslationCorrectionScreen();
        break;
      case StepType.rendering:
        screen = const RenderingScreen();
        break;
      case StepType.videoEditing:
        screen = const VideoEditingScreen();
        break;
      case StepType.youtubeUpload:
        screen = const YouTubeUploadScreen();
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }
}


