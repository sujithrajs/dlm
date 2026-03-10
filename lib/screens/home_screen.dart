import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/workflow_models.dart';
import '../providers/workflow_provider.dart';
import 'workflow_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Translation Workflow'),
        elevation: 0,
      ),
      body: Consumer<WorkflowProvider>(
        builder: (context, workflowProvider, _) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome Section
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome to Video Translation Workflow',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'This app helps you manage your video translation workflow from selection to YouTube upload.',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => _showCreateProjectDialog(context),
                            icon: const Icon(Icons.add),
                            label: const Text('Create New Project'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Workflow Steps Overview
                  const Text(
                    'Workflow Steps',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildWorkflowStepsOverview(),
                  const SizedBox(height: 24),

                  // Active Projects
                  const Text(
                    'Your Projects',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (workflowProvider.projects.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Text(
                            'No projects yet. Create one to get started!',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: workflowProvider.projects.length,
                      itemBuilder: (context, index) {
                        final project = workflowProvider.projects[index];
                        return ProjectCard(project: project);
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

  Widget _buildWorkflowStepsOverview() {
    final steps = [
      {'icon': Icons.video_library, 'title': '1. Select Videos'},
      {'icon': Icons.cloud_upload, 'title': '2. Send to HeyGen'},
      {'icon': Icons.translate, 'title': '3. Translate (Hindi)'},
      {'icon': Icons.edit, 'title': '4. Correct Translation'},
      {'icon': Icons.play_circle_outline, 'title': '5. Render Video'},
      {'icon': Icons.movie_filter, 'title': '6. Edit Video'},
      {'icon': Icons.youtube_searched_for, 'title': '7. Upload to YouTube'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: steps.map((step) {
          return Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Icon(
                      step['icon'] as IconData,
                      size: 32,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 80,
                      child: Text(
                        step['title'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showCreateProjectDialog(BuildContext context) {
    final nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create New Project'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            hintText: 'Enter project name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                context
                    .read<WorkflowProvider>()
                    .createNewProject(nameController.text);
                Navigator.pop(context);
                // Navigate to workflow screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WorkflowScreen(),
                  ),
                );
              }
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final WorkflowProject project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final completedSteps = project.steps.where((s) => s.status == StepStatus.completed).length;
    final progress = completedSteps / project.steps.length;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(project.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'Progress: $completedSteps/${project.steps.length} steps completed',
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Created: ${project.createdAt.toString().split(' ')[0]}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        trailing: SizedBox(
          width: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  context.read<WorkflowProvider>().selectProject(project);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkflowScreen(),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  context.read<WorkflowProvider>().deleteProject(project.id);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


