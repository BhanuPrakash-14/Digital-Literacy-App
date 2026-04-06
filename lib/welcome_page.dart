import 'package:flutter/material.dart';
import 'auth_page.dart';
import 'help_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  String _selectedLanguage = 'English';

  // Localized strings for WelcomePage
  final Map<String, Map<String, String>> _localized = {
    'title': {
      'English': 'Digital Literacy Survey & Guides',
      'Hindi': 'डिजिटल साक्षरता सर्वेक्षण और गाइड्स',
      'Telugu': 'డిజిటల్ లిటరసీ సర్వే & గైడ్స్',
    },
    'desc': {
      'English':
          'Learn essential mobile skills with short lessons, audio narration, and videos. Sign in or create an account to continue.',
      'Hindi':
          'संक्षिप्त पाठ, ऑडियो और वीडियो के साथ मोबाइल कौशल सीखें। जारी रखने के लिए साइन इन करें या खाता बनाएं।',
      'Telugu':
          'చిన్న పాఠాలు, ఆడియో, వీడియోలతో ముఖ్యమైన మొబైల్ నైపుణ్యాలు నేర్చుకోండి. కొనసాగించడానికి సైన్ ఇన్ చేయండి లేదా ఖాతా సృష్టించండి.',
    },
    'getStarted': {
      'English': 'Get Started',
      'Hindi': 'शुरू करें',
      'Telugu': 'ప్రారంభించండి',
    },
    'needHelp': {
      'English': 'Need Help?',
      'Hindi': 'मदद चाहिए?',
      'Telugu': 'సహాయం కావాలా?',
    },
    'welcome': {
      'English': 'Welcome',
      'Hindi': 'स्वागत है',
      'Telugu': 'స్వాగతం',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_localized['welcome']![_selectedLanguage]!),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7F53AC), Color(0xFF647DEE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0EAFC), Color(0xFFCFDEF3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(22.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 10),
                    // Add an image at the top (make sure the asset exists and is listed in pubspec.yaml)
                    SizedBox(
                      height: 120,
                      child: Image.asset(
                        'assets/images/welcome.png', // <-- Add your image here
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image, size: 80),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _localized['title']![_selectedLanguage]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _localized['desc']![_selectedLanguage]!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.language, color: Colors.teal),
                        const SizedBox(width: 10),
                        Text(
                          _selectedLanguage == 'English'
                              ? 'Select Language:'
                              : _selectedLanguage == 'Hindi'
                                  ? 'भाषा चुनें:'
                                  : 'భాషను ఎంచుకోండి:',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 10),
                        DropdownButton<String>(
                          value: _selectedLanguage,
                          items: ['English', 'Hindi', 'Telugu']
                              .map((lang) => DropdownMenuItem(
                                    value: lang,
                                    child: Text(lang),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedLanguage = value!;
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.login),
                      label:
                          Text(_localized['getStarted']![_selectedLanguage]!),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AuthPage(selectedLanguage: _selectedLanguage),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      icon: const Icon(Icons.help_outline),
                      label: Text(_localized['needHelp']![_selectedLanguage]!),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                HelpPage(selectedLanguage: _selectedLanguage),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
