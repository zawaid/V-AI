import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const VaiApp());

class VaiApp extends StatelessWidget {
  const VaiApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'V-AI',
    debugShowCheckedModeBanner: false,
    supportedLocales: const [
      Locale('en'), Locale('ar'), Locale('bn'), Locale('es'), Locale('fr'),
      Locale('hi'), Locale('ur'), Locale('zh'), Locale('ja'), Locale('de'),
    ],
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
      scaffoldBackgroundColor: const Color(0xFFF6FAF7),
      useMaterial3: true,
    ),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('V-AI'), actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Center(child: Text(locale.languageCode.toUpperCase())),
        ),
      ]),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const SizedBox(height: 48),
        Text('Your AI workspace', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('Plan, create and get work done in your language.'),
        const SizedBox(height: 24),
        const TextField(
          minLines: 3,
          maxLines: 6,
          decoration: InputDecoration(
            hintText: 'What would you like V-AI to do?',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: null, child: const Text('Agent connection coming next')),
        const SizedBox(height: 36),
        Text('12 AI capabilities', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        ...const [
          'Document summary + audio', 'Infographic + diagram',
          'Presentation + web page', 'Website + app builder',
          'Music + song', 'Voiceover', 'Avatar video', 'Meeting notes',
          'Logo + brand design', 'AI video + animation',
          'Research + sources', 'Photo edit',
        ].map((item) => Card(child: ListTile(leading: const Icon(Icons.auto_awesome), title: Text(item), subtitle: const Text('Planned module')))),
      ]),
    );
  }
}
