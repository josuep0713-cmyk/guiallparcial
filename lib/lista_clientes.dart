import 'package:flutter/material.dart';
import 'datos_globales.dart';

class ListaClientes extends StatelessWidget {
  const ListaClientes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes Registrados'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: DatosGlobales.clientes.isEmpty
            ? const Center(
                child: Text('No hay clientes registrados.'),
              )
            : ListView.builder(
                itemCount: DatosGlobales.clientes.length,
                itemBuilder: (context, index) {
                  final cliente = DatosGlobales.clientes[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text('${cliente.nombre} (${cliente.id})'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Teléfono: ${cliente.telefono}'),
                          Text('Correo: ${cliente.correo}'),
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
