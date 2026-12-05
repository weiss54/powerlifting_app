import 'package:flutter/material.dart';

void main() => runApp(const PowerliftingApp());

class PowerliftingApp extends StatelessWidget {
  const PowerliftingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Powerlifting',
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(title: const Text('Powerlifting')),
        body: const Center(child: Text('Projet prêt')),
      ),
    );
  }
} 
// Fin 