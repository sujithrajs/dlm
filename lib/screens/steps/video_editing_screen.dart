import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class VideoEditingScreen extends StatefulWidget {
  const VideoEditingScreen({super.key});

  @override
  State<VideoEditingScreen> createState() => _VideoEditingScreenState();
}

class _VideoEditingScreenState extends State<VideoEditingScreen> {
  int _selectedVideoIndex = 0;
  final List<String> _editingTools = [
    'Trim',
    'Crop',
    'Add Watermark',
    'Add Subtitles',
    'Adjust Speed',
    'Add Filter',
  ];

  final List<Map<String, dynamic>> videos = [
    {
      'name': 'video_1_hindi_translated.mp4',
      'duration': '2:00',
      'status': 'Editing',
    },
    {
      'name': 'video_2_hindi_translated.mp4',
      'duration': '3:00',
      'status': 'Pending',
    },
    {
      'name': 'video_3_hindi_translated.mp4',
      'duration': '1:30',
      'status': 'Pending',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 6: Edit Videos'),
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
                        'Edit Rendered Videos',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Fine-tune your videos with professional editing tools before uploading to YouTube.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Select Video to Edit',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: videos.length,
                itemBuilder: (context, index) {
                  final video = videos[index];
                  final isSelected = _selectedVideoIndex == index;

                  return Card(
                    color: isSelected
                        ? Colors.blue.withAlpha(26)
                        : Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.video_file),
                      title: Text(video['name']),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text('Duration: ${video['duration']}'),
                          Text(
                            'Status: ${video['status']}',
                            style: TextStyle(
                              color: video['status'] == 'Editing'
                                  ? Colors.orange
                                  : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      trailing: isSelected
                          ? const Icon(Icons.check_circle,
                              color: Colors.blue)
                          : const Icon(Icons.radio_button_unchecked),
                      onTap: () {
                        setState(() {
                          _selectedVideoIndex = index;
                        });
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Editing Tools',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _editingTools.map((tool) {
                  return ActionChip(
                    label: Text(tool),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$tool tool opened')),
                      );
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Video Preview',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.play_circle_outline,
                            color: Colors.white,
                            size: 64,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _completeStep,
                  child: const Text('Continue to YouTube Upload'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId = project.steps
          .firstWhere((s) => s.type == StepType.videoEditing)
          .id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'editedVideos': videos.length.toString(),
        'status': 'Editing completed',
      });
    }

    Navigator.pop(context);
  }
}


