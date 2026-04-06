import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LessonDetailPage extends StatefulWidget {
  final Map<String, Map<String, String>> lesson;
  final String selectedLanguage;
  final FlutterTts flutterTts;

  const LessonDetailPage({
    required this.lesson,
    required this.selectedLanguage,
    required this.flutterTts,
    super.key,
  });

  @override
  _LessonDetailPageState createState() => _LessonDetailPageState();
}

class _LessonDetailPageState extends State<LessonDetailPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.lesson['video']!['path']!)
      ..initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _speak() async {
    final content = widget.lesson['content']![widget.selectedLanguage]!;
    await widget.flutterTts.setLanguage(
      widget.selectedLanguage == 'Hindi'
          ? 'hi-IN'
          : widget.selectedLanguage == 'Telugu'
              ? 'te-IN'
              : 'en-IN',
    );
    await widget.flutterTts.setPitch(1);
    await widget.flutterTts.speak(content);
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.lesson['title']![widget.selectedLanguage]!;
    final content = widget.lesson['content']![widget.selectedLanguage]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFED6EA0), Color(0xFFEC8C69)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF1EB), Color(0xFFACE0F9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  content,
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Text('🔊'),
                    label: Text('Listen in ${widget.selectedLanguage}'),
                    onPressed: _speak,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(
                      _controller.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                    ),
                    label: Text(
                      _controller.value.isPlaying
                          ? 'Pause Video'
                          : 'Play Video',
                    ),
                    onPressed: () {
                      setState(() {
                        _controller.value.isPlaying
                            ? _controller.pause()
                            : _controller.play();
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              clipBehavior: Clip.antiAlias,
              child: _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : const SizedBox(
                      height: 180,
                      child: Center(child: CircularProgressIndicator()),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
