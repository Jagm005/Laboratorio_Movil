import 'package:flutter/material.dart';
import '../../shared/utils/lab_mocks.dart';

class InventoryPage extends StatefulWidget {
  final String lab;
  const InventoryPage({super.key, required this.lab});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  late List<Map<String, dynamic>> _allItems;
  List<Map<String, dynamic>> _filteredItems = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _allItems = List<Map<String, dynamic>>.from(labLoans[widget.lab] ?? []);
    _filteredItems = _allItems;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredItems = _allItems;
      } else {
        _filteredItems = _allItems.where((item) {
          final nombre = (item['equipo'] ?? '').toString().toLowerCase();
          final id = (item['id'] ?? '').toString().toLowerCase();
          return nombre.contains(query) || id.contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Inventario de ${widget.lab}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_rounded),
            tooltip: 'Agregar artículo',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/inventory/add',
                arguments: {'lab': widget.lab},
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o ID...',
                prefixIcon: const Icon(Icons.search, color: Colors.black54),
                filled: true,
                fillColor: Colors.blue.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filteredItems.isEmpty
                ? const Center(
                    child: Text('No hay artículos en el inventario.'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredItems.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return Card(
                        elevation: 2,
                        child: ListTile(
                          leading: const Icon(
                            Icons.devices_other,
                            color: Colors.blue,
                          ),
                          title: Text(item['equipo'] ?? 'Equipo'),
                          subtitle: Text(
                            'ID: ${item['id']}\nEstado: ${item['estado']}',
                          ),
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
