import 'package:flutter/material.dart';

class LoansPage extends StatelessWidget {
  const LoansPage({super.key, required String lab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Préstamos')),
      body: const Center(
        child: Text('Aquí puedes gestionar los préstamos de equipos.'),
      ),
    );
  }
}
