// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';
// Importa la pantalla de Inicio.
import 'inicio.dart';
// Importa la pantalla de Perfil.
import 'perfil.dart';

// Pantalla Aplicación con AppBar y menú lateral (Drawer).
class Aplicacion extends StatelessWidget {
  // Variable final que recibe el nombre del usuario que inició sesión en LoginPage.
  final String usuario;

  // Constructor constante de la pantalla Aplicación que exige el parámetro usuario.
  const Aplicacion({super.key, required this.usuario});

  // Construye la interfaz visual de la pantalla Aplicación.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de la pantalla.
    return Scaffold(
      // Barra superior con el título "Aplicacion"; Flutter agrega automáticamente el botón ☰ al tener drawer.
      appBar: AppBar(title: const Text('Aplicacion')),
      // Menú lateral desplegable.
      drawer: Drawer(
        // Lista desplazable de opciones del menú.
        child: ListView(
          // Quita el espacio superior por defecto de la lista.
          padding: EdgeInsets.zero,
          // Opciones del menú.
          children: [
            // Encabezado azul del Drawer con el ícono y el texto "Usuario".
            const DrawerHeader(
              // Color de fondo azul del encabezado.
              decoration: BoxDecoration(color: Colors.blue),
              // Contenido del encabezado alineado a la izquierda.
              child: Column(
                // Alinea los elementos al inicio (izquierda).
                crossAxisAlignment: CrossAxisAlignment.start,
                // Centra los elementos verticalmente.
                mainAxisAlignment: MainAxisAlignment.center,
                // Widgets dentro del encabezado del Drawer.
                children: [
                  // Ícono circular blanco de usuario.
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 26,
                    child: Icon(Icons.person, color: Colors.blue, size: 32),
                  ),
                  // Separación vertical de 12 píxeles.
                  SizedBox(height: 12),
                  // Texto "Usuario" en color blanco y negrita.
                  Text(
                    'Usuario',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // Opción Inicio con su ícono y su nombre.
            ListTile(
              // Ícono de casa a la izquierda.
              leading: const Icon(Icons.home),
              // Nombre de la opción.
              title: const Text('Inicio'),
              // Al tocar la opción, cierra el Drawer y navega a InicioScreen.
              onTap: () {
                // Cierra el menú lateral Drawer.
                Navigator.pop(context);
                // Navega hacia la pantalla InicioScreen.
                Navigator.push(
                  // Contexto actual de la pantalla.
                  context,
                  // Ruta hacia InicioScreen.
                  MaterialPageRoute(builder: (context) => const InicioScreen()),
                );
              },
            ),
            // Opción Perfil con su ícono y su nombre.
            ListTile(
              // Ícono de persona a la izquierda.
              leading: const Icon(Icons.person),
              // Nombre de la opción.
              title: const Text('Perfil'),
              // Al tocar la opción, cierra el Drawer y navega a PerfilScreen enviando el usuario.
              onTap: () {
                // Cierra el menú lateral Drawer.
                Navigator.pop(context);
                // Navega hacia PerfilScreen pasando el nombre del usuario.
                Navigator.push(
                  // Contexto actual de la pantalla.
                  context,
                  // Ruta hacia PerfilScreen con el parámetro usuario.
                  MaterialPageRoute(
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ),
                );
              },
            ),
            // Opción Configuración (sin programar en el Taller 8).
            ListTile(
              // Ícono de engranaje a la izquierda.
              leading: const Icon(Icons.settings),
              // Nombre de la opción.
              title: const Text('Configuracion'),
              // Sin navegación programada por ahora; solo cierra el Drawer.
              onTap: () => Navigator.pop(context),
            ),
            // Opción Cerrar sesión (sin programar en el Taller 8).
            ListTile(
              // Ícono de salida a la izquierda.
              leading: const Icon(Icons.logout),
              // Nombre de la opción.
              title: const Text('Cerrar sesion'),
              // Sin diálogo ni cierre de sesión programado por ahora; solo cierra el Drawer.
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      // Cuerpo de la pantalla con el saludo personalizado que incluye el usuario.
      body: Center(
        // Muestra el saludo dinámico recibido desde el Login.
        child: Text('Bienvenido, $usuario'),
      ),
    );
  }
}