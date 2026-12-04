// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';
// Importa la pantalla Aplicación para poder navegar hacia ella.
import 'aplicacion.dart';

// Pantalla de Login; es StatefulWidget porque sus controladores de texto manejan estado.
class LoginPage extends StatefulWidget {
  // Constructor constante de la pantalla Login.
  const LoginPage({super.key});

  // Crea el estado asociado a esta pantalla.
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// Estado de LoginPage: contiene los controladores y la lógica de validación.
class _LoginPageState extends State<LoginPage> {
  // Controlador que lee el texto escrito en el campo Usuario.
  final TextEditingController _usuarioController = TextEditingController();
  // Controlador que lee el texto escrito en el campo Contraseña.
  final TextEditingController _passwordController = TextEditingController();

  // Libera la memoria de los controladores cuando la pantalla se cierra.
  @override
  void dispose() {
    // Libera el controlador de Usuario.
    _usuarioController.dispose();
    // Libera el controlador de Contraseña.
    _passwordController.dispose();
    // Ejecuta la limpieza base de la clase padre.
    super.dispose();
  }

  // Valida las credenciales: navega si son correctas o muestra un error si no lo son.
  void _validarLogin() {
    // Lee el usuario escrito y quita los espacios al inicio y al final.
    final String usuario = _usuarioController.text.trim();
    // Lee la contraseña escrita tal cual.
    final String password = _passwordController.text;

    // Condicional: comprueba que el usuario sea "usuario" y la contraseña "1234".
    if (usuario == 'usuario' && password == '1234') {
      // Navega a la pantalla Aplicación pasándole el nombre del usuario autenticado.
      Navigator.push(
        // Contexto actual de la pantalla.
        context,
        // Ruta de transición con estilo Material que construye la pantalla Aplicación.
        MaterialPageRoute(builder: (context) => Aplicacion(usuario: usuario)),
      );
    } else {
      // Muestra un SnackBar (mensaje emergente en la parte inferior) con el error.
      ScaffoldMessenger.of(context).showSnackBar(
        // Contenido del SnackBar con el texto de error.
        const SnackBar(content: Text('Usuario o contraseña incorrectos')),
      );
    }
  }

  // Construye la interfaz visual de la pantalla Login.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de la pantalla.
    return Scaffold(
      // Barra superior de la pantalla Login.
      appBar: AppBar(title: const Text('Login')),
      // Cuerpo de la pantalla.
      body: Center(
        // Agrega espacio alrededor del formulario.
        child: Padding(
          // Margen interno de 24 píxeles en todos los lados.
          padding: const EdgeInsets.all(24),
          // Organiza los elementos en una columna vertical.
          child: Column(
            // Centra los elementos verticalmente.
            mainAxisAlignment: MainAxisAlignment.center,
            // Lista de widgets del formulario.
            children: [
              // Campo de texto para el nombre de usuario.
              TextField(
                // Controlador que lee lo que el usuario escribe.
                controller: _usuarioController,
                // Decoración visual del campo con etiqueta.
                decoration: const InputDecoration(labelText: 'Usuario'),
              ),
              // Separación vertical de 16 píxeles.
              const SizedBox(height: 16),
              // Campo de texto para la contraseña.
              TextField(
                // Controlador que lee la contraseña.
                controller: _passwordController,
                // Oculta los caracteres escritos.
                obscureText: true,
                // Decoración visual del campo con etiqueta.
                decoration: const InputDecoration(labelText: 'Contraseña'),
              ),
              // Separación vertical de 24 píxeles.
              const SizedBox(height: 24),
              // Botón elevado que dispara la validación.
              ElevatedButton(
                // Al presionar el botón se ejecuta la validación.
                onPressed: _validarLogin,
                // Texto del botón.
                child: const Text('Ingresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}