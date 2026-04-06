import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  final String selectedLanguage;
  const HelpPage({super.key, required this.selectedLanguage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedLanguage == 'Telugu'
            ? 'సహాయం'
            : selectedLanguage == 'Hindi'
                ? 'मदद'
                : 'Help'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4AC29A), Color(0xFFBDFFF3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          '• Choose your preferred language from the dropdown on Home.\n'
          '• Tap any guide to read steps, listen via Text-to-Speech, and watch the video.\n'
          '• Use the sidebar to access Help, Feedback, About, or Logout.\n'
          '• Replace placeholder video links with real MP4 URLs to play videos.',
        ),
      ),
    );
  }
}
