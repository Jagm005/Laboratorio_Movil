import 'package:flutter/material.dart';

class AddInventoryPage extends StatefulWidget {
  final String lab;
  const AddInventoryPage({super.key, required this.lab});

  @override
  State<AddInventoryPage> createState() => _AddInventoryPageState();
}

class _AddInventoryPageState extends State<AddInventoryPage> {
  static const List<String> labs = [
    'Laboratorio de Física',
    'Laboratorio de Software',
    'Laboratorio de Telecomunicaciones',
  ];

  late String selectedLab;

  @override
  void initState() {
    super.initState();
    if (labs.contains(widget.lab)) {
      selectedLab = widget.lab;
    } else {
      selectedLab = labs.first;
    }
  }

  final _formKey = GlobalKey<FormState>();
  String nombre = '';
  String categoria = '';
  String descripcion = '';
  String codigo = '';
  int cantidad = 1;
  String notas = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Agregar artículo a $selectedLab')),
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            elevation: 6,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Selector de laboratorio
                  Row(
                    children: [
                      const Icon(Icons.science, color: Colors.black, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedLab,
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              color: Colors.black,
                            ),
                            dropdownColor: Colors.white,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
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
                                  selectedLab = value;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(
                          Icons.add_box_rounded,
                          size: 48,
                          color: Color.fromARGB(255, 0, 0, 0),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Nuevo artículo',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 24),
                        _styledField(
                          icon: Icons.label,
                          label: 'Nombre',
                          onSaved: (v) => nombre = v ?? '',
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'Campo obligatorio'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        _styledField(
                          icon: Icons.category,
                          label: 'Categoría',
                          onSaved: (v) => categoria = v ?? '',
                        ),
                        const SizedBox(height: 16),
                        _styledField(
                          icon: Icons.description,
                          label: 'Descripción',
                          onSaved: (v) => descripcion = v ?? '',
                          maxLines: 2,
                        ),
                        const SizedBox(height: 16),
                        _styledField(
                          icon: Icons.qr_code,
                          label: 'Código',
                          onSaved: (v) => codigo = v ?? '',
                        ),
                        const SizedBox(height: 16),
                        _styledField(
                          icon: Icons.confirmation_number,
                          label: 'Cantidad',
                          keyboardType: TextInputType.number,
                          initialValue: '1',
                          onSaved: (v) =>
                              cantidad = int.tryParse(v ?? '1') ?? 1,
                          validator: (v) {
                            final n = int.tryParse(v ?? '');
                            if (n == null || n < 1)
                              return 'Debe ser un número mayor a 0';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _styledField(
                          icon: Icons.note_alt,
                          label: 'Notas adicionales',
                          onSaved: (v) => notas = v ?? '',
                          maxLines: 2,
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.save),
                          label: const Text('Guardar artículo'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                            foregroundColor: Colors.white,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 4,
                          ),
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              _formKey.currentState?.save();
                              // Aquí iría la lógica para guardar el artículo
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Artículo guardado (mock)'),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _styledField({
    required IconData icon,
    required String label,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    TextInputType? keyboardType,
    String? initialValue,
    int maxLines = 1,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.black),
        labelText: label,
        filled: true,
        fillColor: Colors.blue.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onSaved: onSaved,
      validator: validator,
      keyboardType: keyboardType,
      initialValue: initialValue,
      maxLines: maxLines,
    );
  }
}
