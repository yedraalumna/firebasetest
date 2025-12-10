import 'package:flutter/material.dart';

// 1. Importamos los paquetes de Firebase
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Este es el archivo que se generó con el configure

// 2. Importamos tu pantalla principal
import 'screens/home_screen.dart';

void main() async {
  // A. Preparamos el entorno de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // B. Inicializamos Firebase con la configuración generada
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // C. Arrancamos la aplicación
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la tarea en el móvil
      title: 'Municipios GC',
      
      // Quitamos la banda roja de Debug
      debugShowCheckedModeBanner: false,

      // Tema visual: Usamos los colores de la bandera de Canarias (Amarillo/Azul)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellowAccent),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue, // Barra azul
          foregroundColor: Colors.white, // Texto blanco
          centerTitle: true,
        ),
      ),

      // D. Llamamos a la pantalla principal (donde estará el Spinner y el Mapa)
      home: const HomeScreen(),
    );
  }
}