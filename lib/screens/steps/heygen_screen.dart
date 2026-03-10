import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class HeyGenScreen extends StatefulWidget {
  const HeyGenScreen({super.key});

  @override
  State<HeyGenScreen> createState() => _HeyGenScreenState();
}

class _HeyGenScreenState extends State<HeyGenScreen> {
  bool _isUploading = false;
  int _uploadProgress = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 2: Send to HeyGen'),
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
                        'Send to HeyGen',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Upload your selected videos to HeyGen for processing.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ListTile(
                        leading: const Icon(Icons.info),
                        title: const Text('HeyGen Configuration'),
                        subtitle: const Text('API Key and Settings'),
                        trailing: const Icon(Icons.arrow_forward),
                        onTap: _showHeyGenConfig,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Upload Status
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Upload Status',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (!_isUploading)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _startUpload,
                            icon: const Icon(Icons.cloud_upload),
                            label: const Text('Upload to HeyGen'),
                          ),
                        )
                      else
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Uploading...'),
                                Text('$_uploadProgress%'),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: _uploadProgress / 100,
                                minHeight: 8,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Videos Status
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Video Processing Status',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildVideoStatusItem('Video 1', 'Processing'),
                      const SizedBox(height: 8),
                      _buildVideoStatusItem('Video 2', 'Queued'),
                      const SizedBox(height: 8),
                      _buildVideoStatusItem('Video 3', 'Queued'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (_uploadProgress == 100)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _completeStep,
                    child: const Text('Continue to Translation'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoStatusItem(String name, String status) {
    final statusColor = status == 'Processing'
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

  void _showHeyGenConfig() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('HeyGen API Configuration'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'API Key',
                border: OutlineInputBorder(),
                hintText: 'Enter your HeyGen API Key',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Video Quality',
                border: OutlineInputBorder(),
                hintText: 'Select quality (HD/Full HD)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Avatar',
                border: OutlineInputBorder(),
                hintText: 'Select avatar',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _startUpload() {
    setState(() {
      _isUploading = true;
    });

    // Simulate upload progress
    Future.doWhile(() async {
      if (_uploadProgress >= 100) {
        return false;
      }
      await Future.delayed(const Duration(milliseconds: 300));
      setState(() {
        _uploadProgress += 10;
      });
      return true;
    });
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId = project.steps.firstWhere((s) => s.type == StepType.heygen).id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'uploadedVideos': '3',
        'status': 'Uploaded to HeyGen',
      });
    }

    Navigator.pop(context);
  }
}

