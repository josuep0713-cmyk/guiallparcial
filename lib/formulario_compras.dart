import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioCompras extends StatefulWidget {
  const FormularioCompras({super.key});

  @override
  State<FormularioCompras> createState() => _FormularioComprasState();
}

class _FormularioComprasState extends State<FormularioCompras> {
  final _numeroController = TextEditingController();
  final _codigoProductoController = TextEditingController();
  final _codigoProveedorController = TextEditingController();
  final _cantidadController = TextEditingController();
  final _fechaController = TextEditingController();
  DateTime? _fechaSeleccionada;

  void _mostrarMensaje(String mensaje, [Color color = Colors.red]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: color,
      ),
    );
  }

  Future<void> _seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaSeleccionada ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (fecha != null) {
      setState(() {
        _fechaSeleccionada = fecha;
        _fechaController.text = '${fecha.day}/${fecha.month}/${fecha.year}';
      });
    }
  }

  void _guardarCompra() {
    final numero = _numeroController.text.trim();
    final codigoProducto = _codigoProductoController.text.trim();
    final codigoProveedor = _codigoProveedorController.text.trim();
    final cantidadTexto = _cantidadController.text.trim();
    final fechaTexto = _fechaController.text.trim();

    if (numero.isEmpty || codigoProducto.isEmpty || codigoProveedor.isEmpty || cantidadTexto.isEmpty || fechaTexto.isEmpty) {
      _mostrarMensaje('Todos los campos son obligatorios.');
      return;
    }

    final cantidad = int.tryParse(cantidadTexto);
    if (cantidad == null) {
      _mostrarMensaje('La cantidad debe ser numérica.');
      return;
    }

    final existeNumero = DatosGlobales.compras.any((compra) => compra.numeroCompra == numero);
    if (existeNumero) {
      _mostrarMensaje('Ya existe una compra con ese número.');
      return;
    }

    if (_fechaSeleccionada == null) {
      _mostrarMensaje('Seleccione una fecha de compra válida.');
      return;
    }

    setState(() {
      DatosGlobales.compras.add(Purchase(
        numeroCompra: numero,
        codigoProducto: codigoProducto,
        codigoProveedor: codigoProveedor,
        cantidad: cantidad,
        fechaCompra: _fechaSeleccionada!,
      ));
    });

    _numeroController.clear();
    _codigoProductoController.clear();
    _codigoProveedorController.clear();
    _cantidadController.clear();
    _fechaController.clear();
    _fechaSeleccionada = null;

    _mostrarMensaje('Compra registrada con éxito.', Colors.green);
  }

  @override
  void dispose() {
    _numeroController.dispose();
    _codigoProductoController.dispose();
    _codigoProveedorController.dispose();
    _cantidadController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Compras'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _numeroController,
                decoration: const InputDecoration(labelText: 'Número de compra'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _codigoProductoController,
                decoration: const InputDecoration(labelText: 'Código del producto'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _codigoProveedorController,
                decoration: const InputDecoration(labelText: 'Código del proveedor'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _cantidadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Cantidad comprada'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _fechaController,
                readOnly: true,
                decoration: const InputDecoration(labelText: 'Fecha de compra'),
                onTap: _seleccionarFecha,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _guardarCompra,
                child: const Text('Guardar compra'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
