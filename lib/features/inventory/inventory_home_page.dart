import 'package:flutter/material.dart';

class InventoryHomePage extends StatelessWidget {
  final String lab;
  final int inventoryCount;
  const InventoryHomePage({
    super.key,
    required this.lab,
    required this.inventoryCount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventario')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.add_box_rounded),
              label: const Text(
                'Agregar artículo',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/inventory/add',
                  arguments: {'lab': lab},
                );
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              icon: const Icon(Icons.inventory_2_rounded),
              label: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Ver inventario', style: TextStyle(fontSize: 18)),
                  SizedBox(width: 12),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      inventoryCount.toString(),
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue,
                side: const BorderSide(color: Colors.blue, width: 2),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/inventory/list',
                  arguments: {'lab': lab},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
