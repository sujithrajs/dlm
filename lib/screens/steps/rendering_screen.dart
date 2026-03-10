import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class RenderingScreen extends StatefulWidget {
  const RenderingScreen({super.key});

  @override
  State<RenderingScreen> createState() => _RenderingScreenState();
}

class _RenderingScreenState extends State<RenderingScreen> {
  bool _isRendering = false;
  int _renderProgress = 0;
  final List<String> renderedVideos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 5: Render in HeyGen'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Render Videos in HeyGen',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'HeyGen will render your videos with the corrected Hindi translations using the selected avatar and voice.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      if (!_isRendering)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _startRendering,
                            icon: const Icon(Icons.play_circle_outline),
                            label: const Text('Start Rendering'),
                          ),
                        )
                      else
                        const SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: null,
                            child: Text('Rendering in progress...'),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (_isRendering)
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Rendering Progress',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Overall Progress'),
                            Text('$_renderProgress%'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: _renderProgress / 100,
                            minHeight: 8,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildRenderStatusItem('Video 1 with Hindi translation', 'Rendering'),
                        const SizedBox(height: 8),
                        _buildRenderStatusItem('Video 2 with Hindi translation', 'Queued'),
                        const SizedBox(height: 8),
                        _buildRenderStatusItem('Video 3 with Hindi translation', 'Queued'),
                      ],
                    ),
                  ),
                ),
              if (renderedVideos.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    const Text(
                      'Rendered Videos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: renderedVideos.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.check_circle,
                                color: Colors.green),
                            title: Text(renderedVideos[index]),
                            subtitle: const Text('Ready for editing'),
                            trailing: const Icon(Icons.download),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              const SizedBox(height: 24),
              if (_renderProgress == 100 && renderedVideos.isNotEmpty)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _completeStep,
                    child: const Text('Continue to Editing'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRenderStatusItem(String name, String status) {
    final statusColor = status == 'Rendering'
        ? Colors.blue
        : status == 'Completed'
            ? Colors.green
            : Colors.grey;

    return Row(
      children: [
        Icon(Icons.video_file, color: statusColor),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name),
              Text(
                status,
                style: TextStyle(fontSize: 12, color: statusColor),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _startRendering() {
    setState(() {
      _isRendering = true;
    });

    Future.doWhile(() async {
      if (_renderProgress >= 100) {
        setState(() {
          renderedVideos.clear();
          renderedVideos.addAll([
            'video_1_hindi_translated.mp4',
            'video_2_hindi_translated.mp4',
            'video_3_hindi_translated.mp4',
          ]);
        });
        return false;
      }
      await Future.delayed(const Duration(milliseconds: 400));
      setState(() {
        _renderProgress += 8;
      });
      return true;
    });
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId =
          project.steps.firstWhere((s) => s.type == StepType.rendering).id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'renderedVideos': renderedVideos.length.toString(),
        'status': 'Rendering completed',
      });
    }

    Navigator.pop(context);
  }
}

