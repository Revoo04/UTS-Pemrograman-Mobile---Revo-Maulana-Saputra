import 'package:flutter/material.dart';
import 'package:flutter_campus_feedback/about_page.dart';
import 'package:flutter_campus_feedback/feedback_form_page.dart';
import 'package:flutter_campus_feedback/feedback_list_page.dart';
import 'package:flutter_campus_feedback/home_page.dart';
import 'package:flutter_campus_feedback/model/feedback_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<FeedbackItem> _feedbackItems = [];
  ThemeMode _themeMode = ThemeMode.system;

  void _addFeedback(FeedbackItem item) {
    setState(() {
      _feedbackItems.add(item);
    });
  }

  void _deleteFeedback(FeedbackItem item) {
    setState(() {
      _feedbackItems.remove(item);
    });
  }

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _navigateToForm(BuildContext context) async {
    final newItem = await Navigator.push<FeedbackItem>(
      context,
      MaterialPageRoute(builder: (_) => const FeedbackFormPage()),
    );

    if (newItem != null) {
      _addFeedback(newItem);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Feedback berhasil disimpan!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  void _navigateToList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeedbackListPage(
          feedbackItems: _feedbackItems,
          onDelete: _deleteFeedback,
        ),
      ),
    );
  }

  void _navigateToAbout(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AboutPage(
          onToggleTheme: _toggleTheme,
          isDarkMode: _themeMode == ThemeMode.dark ||
              (_themeMode == ThemeMode.system &&
                  Theme.of(context).brightness == Brightness.dark),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color uinSeedColor = Color(0xFF028DA9);

    return MaterialApp(
      title: 'Flutter Campus Feedback',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: uinSeedColor,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: uinSeedColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      home: HomePage(
        feedbackCount: _feedbackItems.length,
        onNavigateToForm: (ctx) => _navigateToForm(ctx),
        onNavigateToList: (ctx) => _navigateToList(ctx),
        onNavigateToAbout: (ctx) => _navigateToAbout(ctx),
      ),
    );
  }
}