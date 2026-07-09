import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioProveedores extends StatefulWidget {
  const FormularioProveedores({super.key});

  @override
  State<FormularioProveedores> createState() => _FormularioProveedoresState();
}

class _FormularioProveedoresState extends State<FormularioProveedores> {
  final _codigoController = TextEditingController();
  final _empresaController = TextEditingController();
  final _contactoController = TextEditingController();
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

  void _guardarProveedor() {
    final codigo = _codigoController.text.trim();
    final empresa = _empresaController.text.trim();
    final contacto = _contactoController.text.trim();
    final telefono = _telefonoController.text.trim();
    final correo = _correoController.text.trim();

    if (codigo.isEmpty || empresa.isEmpty || contacto.isEmpty || telefono.isEmpty || correo.isEmpty) {
      _mostrarMensaje('Todos los campos son obligatorios.');
      return;
    }

    final existeCodigo = DatosGlobales.proveedores.any((proveedor) => proveedor.codigo == codigo);
    if (existeCodigo) {
      _mostrarMensaje('Ya existe un proveedor con ese código.');
      return;
    }

    setState(() {
      DatosGlobales.proveedores.add(Supplier(
        codigo: codigo,
        nombreEmpresa: empresa,
        nombreContacto: contacto,
        telefono: telefono,
        correo: correo,
      ));
    });

    _codigoController.clear();
    _empresaController.clear();
    _contactoController.clear();
    _telefonoController.clear();
    _correoController.clear();

    _mostrarMensaje('Proveedor registrado con éxito.', Colors.green);
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _empresaController.dispose();
    _contactoController.dispose();
    _telefonoController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Proveedores'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _codigoController,
                decoration: const InputDecoration(labelText: 'Código del proveedor'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _empresaController,
                decoration: const InputDecoration(labelText: 'Nombre de la empresa'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _contactoController,
                decoration: const InputDecoration(labelText: 'Nombre del contacto'),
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
                onPressed: _guardarProveedor,
                child: const Text('Guardar proveedor'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
