import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class YouTubeUploadScreen extends StatefulWidget {
  const YouTubeUploadScreen({super.key});

  @override
  State<YouTubeUploadScreen> createState() => _YouTubeUploadScreenState();
}

class _YouTubeUploadScreenState extends State<YouTubeUploadScreen> {
  bool _isAuthenticated = false;
  bool _isUploading = false;
  int _uploadProgress = 0;
  final List<Map<String, dynamic>> uploadedVideos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 7: Upload to YouTube'),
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
                        'Upload to YouTube',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Upload your edited Hindi translation videos to YouTube.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      if (!_isAuthenticated)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _authenticateYouTube,
                            icon: const Icon(Icons.login),
                            label: const Text('Connect YouTube Account'),
                          ),
                        )
                      else
                        Row(
                          children: [
                            const Icon(Icons.check_circle,
                                color: Colors.green),
                            const SizedBox(width: 8),
                            const Text('YouTube Account Connected'),
                            const Spacer(),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _isAuthenticated = false;
                                });
                              },
                              child: const Text('Disconnect'),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (_isAuthenticated)
                Column(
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
                              'Upload Settings',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              decoration: const InputDecoration(
                                labelText: 'Video Title',
                                hintText: 'Enter video title',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              maxLines: 3,
                              decoration: const InputDecoration(
                                labelText: 'Description',
                                hintText: 'Enter video description',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              decoration: const InputDecoration(
                                labelText: 'Tags',
                                hintText: 'Enter tags separated by comma',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            DropdownButtonFormField(
                              decoration: const InputDecoration(
                                labelText: 'Visibility',
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 'public',
                                  child: Text('Public'),
                                ),
                                DropdownMenuItem(
                                  value: 'private',
                                  child: Text('Private'),
                                ),
                                DropdownMenuItem(
                                  value: 'unlisted',
                                  child: Text('Unlisted'),
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                            const SizedBox(height: 12),
                            CheckboxListTile(
                              title: const Text('Allow comments'),
                              value: true,
                              onChanged: (value) {},
                            ),
                            CheckboxListTile(
                              title: const Text('Allow ratings'),
                              value: true,
                              onChanged: (value) {},
                            ),
                          ],
                        ),
                      ),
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
                              'Videos to Upload',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            CheckboxListTile(
                              title: const Text('video_1_hindi_translated.mp4'),
                              subtitle: const Text('2:00 - 45 MB'),
                              value: true,
                              onChanged: (value) {},
                            ),
                            CheckboxListTile(
                              title: const Text('video_2_hindi_translated.mp4'),
                              subtitle: const Text('3:00 - 67 MB'),
                              value: true,
                              onChanged: (value) {},
                            ),
                            CheckboxListTile(
                              title: const Text('video_3_hindi_translated.mp4'),
                              subtitle: const Text('1:30 - 34 MB'),
                              value: true,
                              onChanged: (value) {},
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!_isUploading)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _startUpload,
                          icon: const Icon(Icons.cloud_upload),
                          label: const Text('Start Upload'),
                        ),
                      ),
                    if (_isUploading)
                      Card(
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Upload Progress',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Overall Progress'),
                                  Text('$_uploadProgress%'),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: _uploadProgress / 100,
                                  minHeight: 8,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildUploadStatusItem('video_1_hindi_translated.mp4', 'Uploading'),
                              const SizedBox(height: 8),
                              _buildUploadStatusItem('video_2_hindi_translated.mp4', 'Queued'),
                              const SizedBox(height: 8),
                              _buildUploadStatusItem('video_3_hindi_translated.mp4', 'Queued'),
                            ],
                          ),
                        ),
                      ),
                    if (uploadedVideos.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 24),
                          const Text(
                            'Uploaded Videos',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: uploadedVideos.length,
                            itemBuilder: (context, index) {
                              final video = uploadedVideos[index];
                              return Card(
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  ),
                                  title: Text(video['title']),
                                  subtitle: Text(video['url']),
                                  trailing: IconButton(
                                    icon: const Icon(Icons.open_in_browser),
                                    onPressed: () {},
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    if (_uploadProgress == 100 && uploadedVideos.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _completeStep,
                            child: const Text('Complete Workflow'),
                          ),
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

  Widget _buildUploadStatusItem(String name, String status) {
    final statusColor = status == 'Uploading'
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

  void _authenticateYouTube() {
    setState(() {
      _isAuthenticated = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('YouTube account connected successfully')),
    );
  }

  void _startUpload() {
    setState(() {
      _isUploading = true;
    });

    Future.doWhile(() async {
      if (_uploadProgress >= 100) {
        setState(() {
          uploadedVideos.addAll([
            {
              'title': 'Hindi Translation - Video 1',
              'url': 'https://youtube.com/watch?v=sample1',
            },
            {
              'title': 'Hindi Translation - Video 2',
              'url': 'https://youtube.com/watch?v=sample2',
            },
            {
              'title': 'Hindi Translation - Video 3',
              'url': 'https://youtube.com/watch?v=sample3',
            },
          ]);
        });
        return false;
      }
      await Future.delayed(const Duration(milliseconds: 400));
      setState(() {
        _uploadProgress += 5;
      });
      return true;
    });
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId = project.steps
          .firstWhere((s) => s.type == StepType.youtubeUpload)
          .id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'uploadedVideos': uploadedVideos.length.toString(),
        'status': 'All videos uploaded to YouTube',
      });
    }

    // Show completion dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Workflow Completed! 🎉'),
        content: const Text(
          'All your videos have been successfully translated to Hindi and uploaded to YouTube.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}

