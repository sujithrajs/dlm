import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class VideoSelectionScreen extends StatefulWidget {
  const VideoSelectionScreen({super.key});

  @override
  State<VideoSelectionScreen> createState() => _VideoSelectionScreenState();
}

class _VideoSelectionScreenState extends State<VideoSelectionScreen> {
  final List<VideoItem> selectedVideos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 1: Select Videos'),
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
                        'Select Videos to Translate',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Choose video files from your device that you want to translate to Hindi.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _showVideoSelectionDialog,
                          icon: const Icon(Icons.add_photo_alternate),
                          label: const Text('Add Video'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (selectedVideos.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selected Videos',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: selectedVideos.length,
                      itemBuilder: (context, index) {
                        final video = selectedVideos[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.video_file),
                            title: Text(video.name),
                            subtitle: Text(
                              'Duration: ${video.durationInSeconds} seconds',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  selectedVideos.removeAt(index);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _completeStep,
                        child: const Text('Continue to HeyGen'),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVideoSelectionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Video'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Sample Video 1'),
              onTap: () {
                setState(() {
                  selectedVideos.add(VideoItem(
                    name: 'Sample Video 1',
                    path: '/storage/sample_video_1.mp4',
                    durationInSeconds: 120,
                  ));
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Sample Video 2'),
              onTap: () {
                setState(() {
                  selectedVideos.add(VideoItem(
                    name: 'Sample Video 2',
                    path: '/storage/sample_video_2.mp4',
                    durationInSeconds: 180,
                  ));
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Sample Video 3'),
              onTap: () {
                setState(() {
                  selectedVideos.add(VideoItem(
                    name: 'Sample Video 3',
                    path: '/storage/sample_video_3.mp4',
                    durationInSeconds: 90,
                  ));
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId = project.steps
          .firstWhere((s) => s.type == StepType.videoSelection)
          .id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'videoCount': selectedVideos.length.toString(),
        'totalDuration': selectedVideos.fold<int>(
          0,
          (sum, video) => sum + video.durationInSeconds,
        ),
      });
    }

    Navigator.pop(context);
  }
}

