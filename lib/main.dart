import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/office_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => OfficeProvider(),
      child: const KantorKitaApp(),
    ),
  );
}

class KantorKitaApp extends StatelessWidget {
  const KantorKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KantorKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1D4ED8),
      ),
      home: const HomeScreen(),
    );
  }
}