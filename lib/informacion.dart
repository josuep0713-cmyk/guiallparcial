import 'package:flutter/material.dart';

class Informacion extends StatelessWidget {
  const Informacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Información del Sistema'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            Text('Nombre del sistema: Sistema de Gestión de Inventario', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text('Nombre completo del estudiante: Nombre Apellido', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text('Número de cuenta: 12345678', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text('Clase: Desarrollo de Aplicaciones Móviles', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text('Universidad: Nombre de la Universidad', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
