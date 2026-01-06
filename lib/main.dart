import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'domain/models/health_session.dart';
import 'presentation/screens/health_result_screen.dart';

void main() {
  runApp(const HealthApp());
}

class HealthApp extends StatelessWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HealthResultScreen(session: HealthSession.sample),
    );
  }
}
