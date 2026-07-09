import 'package:flutter/material.dart';
import 'datos_globales.dart';

class FormularioProductos extends StatefulWidget {
  const FormularioProductos({super.key});

  @override
  State<FormularioProductos> createState() => _FormularioProductosState();
}

class _FormularioProductosState extends State<FormularioProductos> {
  final _codigoController = TextEditingController();
  final _nombreController = TextEditingController();
  final _categoriaController = TextEditingController();
  final _precioController = TextEditingController();
  final _cantidadController = TextEditingController();

  void _mostrarMensaje(String mensaje, [Color color = Colors.red]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: color,
      ),
    );
  }

  void _guardarProducto() {
    final codigo = _codigoController.text.trim();
    final nombre = _nombreController.text.trim();
    final categoria = _categoriaController.text.trim();
    final precioTexto = _precioController.text.trim();
    final cantidadTexto = _cantidadController.text.trim();

    if (codigo.isEmpty || nombre.isEmpty || categoria.isEmpty || precioTexto.isEmpty || cantidadTexto.isEmpty) {
      _mostrarMensaje('Todos los campos son obligatorios.');
      return;
    }

    final precio = double.tryParse(precioTexto);
    if (precio == null) {
      _mostrarMensaje('El precio debe ser numérico.');
      return;
    }

    final cantidad = int.tryParse(cantidadTexto);
    if (cantidad == null) {
      _mostrarMensaje('La cantidad debe ser numérica.');
      return;
    }

    final existeCodigo = DatosGlobales.productos.any((producto) => producto.codigo == codigo);
    if (existeCodigo) {
      _mostrarMensaje('Ya existe un producto con ese código.');
      return;
    }

    setState(() {
      DatosGlobales.productos.add(Product(
        codigo: codigo,
        nombre: nombre,
        categoria: categoria,
        precio: precio,
        cantidad: cantidad,
      ));
    });

    _codigoController.clear();
    _nombreController.clear();
    _categoriaController.clear();
    _precioController.clear();
    _cantidadController.clear();

    _mostrarMensaje('Producto registrado con éxito.', Colors.green);
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _nombreController.dispose();
    _categoriaController.dispose();
    _precioController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Productos'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _codigoController,
                decoration: const InputDecoration(labelText: 'Código del producto'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre del producto'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _categoriaController,
                decoration: const InputDecoration(labelText: 'Categoría'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _precioController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Precio'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _cantidadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Cantidad disponible'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _guardarProducto,
                child: const Text('Guardar producto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
