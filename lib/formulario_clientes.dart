import 'package:flutter/material.dart';
import 'datos_globales.dart';
import 'lista_clientes.dart';

class FormularioClientes extends StatefulWidget {
  const FormularioClientes({super.key});

  @override
  State<FormularioClientes> createState() => _FormularioClientesState();
}

class _FormularioClientesState extends State<FormularioClientes> {
  final _idController = TextEditingController();
  final _nombreController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _correoController = TextEditingController();

  void _mostrarMensaje(String mensaje, [Color color = Colors.red]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: color,
      ),
    );
  }

  void _guardarCliente() {
    final id = _idController.text.trim();
    final nombre = _nombreController.text.trim();
    final telefono = _telefonoController.text.trim();
    final correo = _correoController.text.trim();

    if (id.isEmpty || nombre.isEmpty || telefono.isEmpty || correo.isEmpty) {
      _mostrarMensaje('Todos los campos son obligatorios.');
      return;
    }

    final existeCliente = DatosGlobales.clientes.any((cliente) => cliente.id == id);
    if (existeCliente) {
      _mostrarMensaje('Ya existe un cliente con ese ID.');
      return;
    }

    setState(() {
      DatosGlobales.clientes.add(Client(
        id: id,
        nombre: nombre,
        telefono: telefono,
        correo: correo,
      ));
    });

    _idController.clear();
    _nombreController.clear();
    _telefonoController.clear();
    _correoController.clear();

    _mostrarMensaje('Cliente registrado con éxito.', Colors.green);
  }

  @override
  void dispose() {
    _idController.dispose();
    _nombreController.dispose();
    _telefonoController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Clientes'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _idController,
                decoration: const InputDecoration(labelText: 'ID del cliente'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre del cliente'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _telefonoController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Teléfono'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Correo electrónico'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _guardarCliente,
                child: const Text('Guardar cliente'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListaClientes(),
                    ),
                  );
                },
                child: const Text('Ver clientes registrados'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
