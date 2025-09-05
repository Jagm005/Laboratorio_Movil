import 'package:flutter/material.dart';

/// Barra de navegación inferior para LabLoan Mobile
class MainNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const MainNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard),
          label: 'Panel de control',
        ),
        NavigationDestination(icon: Icon(Icons.assignment), label: 'Préstamos'),
        NavigationDestination(icon: Icon(Icons.inventory), label: 'Inventario'),
        NavigationDestination(
          icon: Icon(Icons.upload_file),
          label: 'Importar datos',
        ),
      ],
    );
  }
}
