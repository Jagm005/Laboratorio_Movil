import 'package:flutter/material.dart';

class LabsPage extends StatelessWidget {
  const LabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laboratorios')),
      body: const Center(child: Text('Gestión de laboratorios')),
    );
  }
}
