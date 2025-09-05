import 'package:flutter/material.dart';
import 'shared/theme/app_theme.dart';
import 'features/auth/login_page.dart';

import 'features/dashboard/main_shell.dart';
import 'features/loans/loans_page.dart';
import 'features/inventory/inventory_page.dart';
import 'features/inventory/add_inventory_page.dart';
import 'features/import_data/import_data_page.dart';

void main() {
  runApp(const LabLoanApp());
}

/// LabLoan Mobile App principal
class LabLoanApp extends StatelessWidget {
  const LabLoanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LabLoan Mobile',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      // Localización automática eliminada. App solo en español.
      initialRoute: '/login',
      routes: {
        '/login': (_) => const LoginPage(),
        '/dashboard': (_) => const MainShell(),
        '/loans': (_) => LoansPage(lab: 'Laboratorio de Física'),
        '/inventory': (context) {
          final args =
              ModalRoute.of(context)?.settings.arguments
                  as Map<String, dynamic>?;
          final lab = args != null && args['lab'] != null
              ? args['lab'] as String
              : 'Laboratorio de Física';
          return InventoryPage(lab: lab);
        },
        '/import': (_) => ImportDataPage(lab: 'Laboratorio de Física'),
        '/inventory/add': (context) {
          final args =
              ModalRoute.of(context)?.settings.arguments
                  as Map<String, dynamic>?;
          final lab = args != null && args['lab'] != null
              ? args['lab'] as String
              : 'Laboratorio de Física';
          return AddInventoryPage(lab: lab);
        },
      },
    );
  }
}

// ...existing code...
