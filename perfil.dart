// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';

// Pantalla de Perfil; recibe el nombre del usuario que inició sesión.
class PerfilScreen extends StatelessWidget {
  // Variable final que almacena el nombre de usuario recibido desde Aplicacion.
  final String usuario;

  // Constructor constante que exige el parámetro nombrado usuario.
  const PerfilScreen({super.key, required this.usuario});

  // Construye la interfaz visual de la pantalla de Perfil.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de la pantalla.
    return Scaffold(
      // Barra superior con el título "Perfil".
      appBar: AppBar(title: const Text('Perfil')),
      // Cuerpo centrado en la pantalla.
      body: Center(
        // Columna vertical para mostrar el ícono y los datos del usuario.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de widgets de la pantalla Perfil.
          children: [
            // Ícono circular de perfil de usuario.
            const Icon(Icons.account_circle_outlined, size: 100, color: Colors.blue),
            // Separación vertical de 16 píxeles.
            const SizedBox(height: 16),
            // Título de la sección de datos.
            const Text(
              'Datos del usuario',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // Separación vertical de 8 píxeles.
            const SizedBox(height: 8),
            // Muestra dinámicamente el nombre del usuario recibido.
            Text(
              'Usuario: $usuario',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}