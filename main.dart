// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';
// Importa la pantalla de Login desde la carpeta lib/diseno/.
import 'diseno/login.dart';

// Punto de entrada de la aplicación; Flutter ejecuta esta función primero.
void main() {
  // Inicia la aplicación mostrando el widget raíz MiApp.
  runApp(const MiApp());
}

// Widget raíz de la aplicación.
class MiApp extends StatelessWidget {
  // Constructor constante del widget raíz.
  const MiApp({super.key});

  // Describe la estructura general de la aplicación.
  @override
  Widget build(BuildContext context) {
    // MaterialApp configura el tema y la navegación de la app.
    return MaterialApp(
      // Oculta la etiqueta roja "DEBUG" de la esquina.
      debugShowCheckedModeBanner: false,
      // Configura la paleta de colores y el estilo visual global de la app.
      theme: ThemeData(
        // Genera la combinación de colores tomando el azul como color base.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // Estiliza todas las barras superiores (AppBar) en azul con texto blanco.
        appBarTheme: const AppBarTheme(
          // Define el color de fondo azul de la barra superior.
          backgroundColor: Colors.blue,
          // Define el color blanco para el título y los íconos de la barra.
          foregroundColor: Colors.white,
        ),
      ),
      // Define la pantalla inicial: el Login.
      home: const LoginPage(),
    );
  }
}