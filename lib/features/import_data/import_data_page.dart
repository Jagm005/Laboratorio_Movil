import 'package:flutter/material.dart';

class ImportDataPage extends StatelessWidget {
  const ImportDataPage({super.key, required String lab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Importar datos')),
      body: const Center(child: Text('Importación de datos al sistema')),
    );
  }
}
