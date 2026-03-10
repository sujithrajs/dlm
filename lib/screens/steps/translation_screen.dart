import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/workflow_models.dart';
import '../../providers/workflow_provider.dart';

class TranslationScreen extends StatefulWidget {
  const TranslationScreen({super.key});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  final List<TranslationItem> translations = [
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

  bool _isTranslating = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 3: Translate to Hindi'),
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
                        'Automatic Translation to Hindi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'The system automatically translates video content to Hindi using AI translation services.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      if (!_isTranslating)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _startTranslation,
                            icon: const Icon(Icons.translate),
                            label: const Text('Start Translation'),
                          ),
                        )
                      else
                        const SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: null,
                            child: Text('Translating...'),
                          ),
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
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Original:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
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
                  child: const Text('Continue to Review & Correct'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startTranslation() {
    setState(() {
      _isTranslating = true;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isTranslating = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Translation completed!')),
        );
      }
    });
  }

  void _completeStep() {
    final workflowProvider = context.read<WorkflowProvider>();
    final project = workflowProvider.currentProject;

    if (project != null) {
      final stepId =
          project.steps.firstWhere((s) => s.type == StepType.translation).id;

      workflowProvider.updateStepStatus(stepId, StepStatus.completed);
      workflowProvider.updateStepData(stepId, {
        'translatedTexts': translations.length.toString(),
        'language': 'Hindi',
      });
    }

    Navigator.pop(context);
  }
}


