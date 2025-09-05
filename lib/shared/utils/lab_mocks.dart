/// Mocks globales para inventario y préstamos por laboratorio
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
