import 'package:flutter/material.dart';
import 'datos_globales.dart';

class InventarioProductos extends StatefulWidget {
  const InventarioProductos({super.key});

  @override
  State<InventarioProductos> createState() => _InventarioProductosState();
}

class _InventarioProductosState extends State<InventarioProductos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario de Productos'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: DatosGlobales.productos.isEmpty
            ? const Center(
                child: Text('No hay productos registrados.'),
              )
            : ListView.builder(
                itemCount: DatosGlobales.productos.length,
                itemBuilder: (context, index) {
                  final producto = DatosGlobales.productos[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('${producto.nombre} (${producto.codigo})'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Categoría: ${producto.categoria}'),
                          Text('Precio: Q${producto.precio.toStringAsFixed(2)}'),
                          Text('Cantidad disponible: ${producto.cantidad}'),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
