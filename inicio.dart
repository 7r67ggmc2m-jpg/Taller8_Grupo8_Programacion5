// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';

// Pantalla de Inicio; es StatelessWidget porque su contenido es estático.
class InicioScreen extends StatelessWidget {
  // Constructor constante con super.key.
  const InicioScreen({super.key});

  // Construye la interfaz visual de la pantalla de Inicio.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica con AppBar y cuerpo.
    return Scaffold(
      // Barra superior con el título "Inicio" y flecha automática para regresar.
      appBar: AppBar(title: const Text('Inicio')),
      // Cuerpo centrado en la pantalla.
      body: const Center(
        // Columna vertical para apilar el ícono y el texto de bienvenida.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de widgets de la pantalla Inicio.
          children: [
            // Ícono grande de casa en color azul.
            Icon(Icons.home_outlined, size: 90, color: Colors.blue),
            // Separación vertical de 16 píxeles.
            SizedBox(height: 16),
            // Texto principal de bienvenida en negrita.
            Text(
              'Pantalla de Inicio',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}