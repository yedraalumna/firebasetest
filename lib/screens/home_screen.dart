// Archivo: lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';
import 'map_screen.dart'; // <--- IMPORTANTE: Importamos la pantalla del mapa

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FirebaseService _firebaseService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Municipios de GC')),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firebaseService.obtenerMunicipios(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Error'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return const Center(child: Text('Sin datos'));

          List<DocumentSnapshot> documentos = snapshot.data!.docs;

          return ListView.builder(
            itemCount: documentos.length,
            itemBuilder: (context, index) {
              Map<String, dynamic> data = documentos[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: const Icon(Icons.location_city, color: Colors.blue),
                  title: Text(data['nombre'] ?? 'Sin nombre', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Población: ${data['poblacion']}'),
                  
                  // BOTÓN PARA IR AL MAPA
                  trailing: IconButton(
                    icon: const Icon(Icons.map, color: Colors.green),
                    onPressed: () {
                      // 1. Extraemos el GeoPoint de Firebase
                      GeoPoint ubicacion = data['coordenadas'];

                      // 2. Navegamos a la pantalla del mapa pasándole los datos
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MapScreen(
                            nombreMunicipio: data['nombre'],
                            latitud: ubicacion.latitude,
                            longitud: ubicacion.longitude,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}