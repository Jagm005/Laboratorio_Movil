import 'package:flutter/material.dart';
import '../../shared/widgets/main_nav_bar.dart';
import '../loans/loans_page.dart';
import '../inventory/inventory_page.dart';
import '../import_data/import_data_page.dart';
import 'dashboard_page.dart';

/// Widget principal con barra de navegación inferior y navegación entre secciones
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  String _selectedLab = 'Laboratorio de Física';

  static const List<String> labs = [
    'Laboratorio de Física',
    'Laboratorio de Software',
    'Laboratorio de Telecomunicaciones',
  ];
  void _goToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> _pages = [
      DashboardPage(
        lab: _selectedLab,
        onPanelTap: (tabIndex) => _goToTab(tabIndex),
      ),
      LoansPage(lab: _selectedLab),
      InventoryPage(key: ValueKey(_selectedLab), lab: _selectedLab),
      ImportDataPage(lab: _selectedLab),
    ];
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blueAccent, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.science,
                      color: Colors.blueAccent,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedLab,
                          icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.blueAccent,
                          ),
                          dropdownColor: Colors.white,
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                          items: labs
                              .map(
                                (lab) => DropdownMenuItem(
                                  value: lab,
                                  child: Text(lab),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                _selectedLab = value;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: MainNavBar(
        currentIndex: _currentIndex,
        onTap: _goToTab,
      ),
    );
  }
}

// ...existing code...
