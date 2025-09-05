import 'package:flutter/material.dart';

/// Dashboard principal de la app

typedef PanelTapCallback = void Function(int tabIndex);

final Map<String, List<Map<String, dynamic>>> labLoans = {
  'Laboratorio de Física': [
    {
      'id': '1',
      'equipo': 'Osciloscopio',
      'usuario': 'Juan Pérez',
      'fecha': DateTime.now().subtract(const Duration(days: 1)),
      'estado': 'activo',
      'vencido': false,
    },
    {
      'id': '2',
      'equipo': 'Multímetro',
      'usuario': 'Ana López',
      'fecha': DateTime.now().subtract(const Duration(days: 2)),
      'estado': 'vencido',
      'vencido': true,
    },
  ],
  'Laboratorio de Software': [
    {
      'id': '3',
      'equipo': 'Laptop',
      'usuario': 'Pedro Software',
      'fecha': DateTime.now().subtract(const Duration(days: 1)),
      'estado': 'activo',
      'vencido': false,
    },
  ],
  'Laboratorio de Telecomunicaciones': [
    {
      'id': '4',
      'equipo': 'Router',
      'usuario': 'Lucía Telco',
      'fecha': DateTime.now().subtract(const Duration(days: 3)),
      'estado': 'activo',
      'vencido': false,
    },
  ],
};

final Map<String, int> labInventory = {
  'Laboratorio de Física': 42,
  'Laboratorio de Software': 15,
  'Laboratorio de Telecomunicaciones': 27,
};

class DashboardPage extends StatelessWidget {
  final String lab;
  final PanelTapCallback? onPanelTap;
  const DashboardPage({super.key, required this.lab, this.onPanelTap});

  List<Map<String, dynamic>> get mockLoans => labLoans[lab] ?? [];
  int get mockInventoryCount => labInventory[lab] ?? 0;

  @override
  Widget build(BuildContext context) {
    final activos = mockLoans.where((l) => l['estado'] == 'activo').length;
    final vencidos = mockLoans.where((l) => l['vencido'] == true).length;
    final recientes = List<Map<String, dynamic>>.from(mockLoans)
      ..sort(
        (a, b) => (b['fecha'] as DateTime).compareTo(a['fecha'] as DateTime),
      );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Préstamos activos',
                  value: activos.toString(),
                  color: Colors.blue,
                  icon: Icons.assignment,
                  onTap: () => onPanelTap?.call(1),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SummaryCard(
                  title: 'Equipos en inventario',
                  value: mockInventoryCount.toString(),
                  color: Colors.green,
                  icon: Icons.inventory,
                  onTap: () => onPanelTap?.call(2),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SummaryCard(
                  title: 'Préstamos vencidos',
                  value: vencidos.toString(),
                  color: Colors.red,
                  icon: Icons.warning,
                  onTap: () => onPanelTap?.call(
                    1,
                  ), // Puedes agregar lógica de filtro en LoansPage
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Text(
            'Últimos 5 préstamos',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: recientes.length > 5 ? 5 : recientes.length,
              itemBuilder: (context, index) {
                final loan = recientes[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.devices_other),
                    title: Text(loan['equipo']),
                    subtitle: Text(
                      'Usuario: ${loan['usuario']}\nFecha: '
                      '${(loan['fecha'] as DateTime).day}/'
                      '${(loan['fecha'] as DateTime).month}/'
                      '${(loan['fecha'] as DateTime).year}',
                    ),
                    trailing: loan['vencido']
                        ? const Icon(Icons.warning, color: Colors.red)
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(color: Colors.black),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
