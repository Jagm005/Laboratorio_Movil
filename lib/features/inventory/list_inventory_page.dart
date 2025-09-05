import 'package:flutter/material.dart';

class ListInventoryPage extends StatelessWidget {
  final String lab;
  const ListInventoryPage({super.key, required this.lab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inventario de $lab')),
      body: const Center(
        child: Text('Lista de artículos del inventario (mock)'),
      ),
    );
  }
}
