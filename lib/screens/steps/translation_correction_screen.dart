import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class TranslationCorrectionScreen extends StatefulWidget {
  const TranslationCorrectionScreen({super.key});

  @override
  State<TranslationCorrectionScreen> createState() =>
      _TranslationCorrectionScreenState();
}

class _TranslationCorrectionScreenState
    extends State<TranslationCorrectionScreen> {
  late List<TranslationItem> translations;
  int _editingIndex = -1;

  @override
  void initState() {
    super.initState();
    translations = [
      TranslationItem(
        videoId: 'video1',
        originalText: 'Hello, this is a sample video for translation.',
        translatedText: 'नमस्ते, यह अनुवाद के लिए एक नमूना वीडियो है।',
      ),
      TranslationItem(
        videoId: 'video1',
        originalText: 'We are learning how to translate videos to Hindi.',
        translatedText: 'हम सीख रहे हैं कि वीडियो को हिंदी में कैसे अनुवाद करें।',
      ),
      TranslationItem(
        videoId: 'video2',
        originalText: 'This workflow helps you manage translations efficiently.',
        translatedText:
            'यह वर्कफ़्लो आपको अनुवाद को कुशलतापूर्वक प्रबंधित करने में मदद करता है।',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 4: Correct Translations'),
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
                        'Review & Correct Translations',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Review the automatic translations and make corrections if needed to ensure accuracy.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Translations',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: translations.length,
                itemBuilder: (context, index) {
                  final translation = translations[index];
                  final isEditing = _editingIndex == index;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Original:',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                              ),
                              if (isEditing)
                                TextButton(
                                  onPressed: () => setState(() {
                                    _editingIndex = -1;
                                  }),
                                  child: const Text('Done'),
                                )
                              else
                                IconButton(
                                  icon: const Icon(Icons.edit, size: 18),
                                  onPressed: () => setState(() {
                                    _editingIndex = index;
                                  }),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(translation.originalText),
                          const SizedBox(height: 12),
                          const Text(
                            'Translated (Hindi):',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (isEditing)
                            TextField(
                              controller: TextEditingController(
                                text: translation.translatedText,
                              ),
                              maxLines: 3,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Enter corrected translation',
                              ),
                              onChanged: (value) {
                                translations[index] =
                                    translation.copyWith(translatedText: value);
                              },
                            )
                          else
                            Text(
                              translation.translatedText,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                                color: Colors.blue,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _completeStep,
                  child: const Text('Continue to Rendering'),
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
          .firstWhere((s) => s.type == StepType.translationCorrection)
          .id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'correctedItems': translations.length.toString(),
        'status': 'Corrections completed',
      });
    }

    Navigator.pop(context);
  }
}


