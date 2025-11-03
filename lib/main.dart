import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'queue_manager.dart';
import 'home_screen.dart';
// import 'splash_screen.dart'; // 🔹 Uncomment when splash screen file is ready

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => QueueManager(),
      child: const DigitalQueueManager(),
    ),
  );
}

class DigitalQueueManager extends StatelessWidget {
  const DigitalQueueManager({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Queue Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      // home: const SplashScreen(), // 🔹 Uncomment later
      home: const HomeScreen(), // 👈 Current entry point
    );
  }
}
