import 'package:flutter/material.dart';
import 'formulario_productos.dart';
import 'formulario_proveedores.dart';
import 'formulario_compras.dart';
import 'formulario_clientes.dart';
import 'inventario_productos.dart';
import 'informacion.dart';

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Gestión de Inventario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioProductos(),
                  ),
                );
              },
              child: const Text('Registro de Productos'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioProveedores(),
                  ),
                );
              },
              child: const Text('Registro de Proveedores'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioCompras(),
                  ),
                );
              },
              child: const Text('Registro de Compras'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InventarioProductos(),
                  ),
                );
              },
              child: const Text('Inventario de Productos'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FormularioClientes(),
                  ),
                );
              },
              child: const Text('Registro de Clientes'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Informacion(),
                  ),
                );
              },
              child: const Text('Información del Sistema'),
            ),
          ],
        ),
      ),
    );
  }
}
