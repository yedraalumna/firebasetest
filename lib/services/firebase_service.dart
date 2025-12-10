import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  // Conexión a la base de datos
  FirebaseFirestore db = FirebaseFirestore.instance;
  final String municipio = "municipio"; // Nombre de tu tabla

  // CREATE: Guardar un municipio nuevo
  // Nota que pedimos latitud y longitud por separado para crear el GeoPoint
  Future<void> guardarMunicipio({
    required String nombre,
    required int poblacion,
    required String superficie, // double porque puede ser 25.5 km2
    required String festivo,
    required String patron,
    required double latitud,    // Necesario para el mapa
    required double longitud,   // Necesario para el mapa
  }) async {
    
    await db.collection(municipio).add({
      'nombre': nombre,
      'poblacion': poblacion,
      'superficie': superficie,
      'festivo': festivo,
      'patron': patron,
      // GeoPoint es el tipo de dato especial de Firebase para mapas
      'coordenadas': GeoPoint(latitud, longitud), 
    });
  }

  // READ: Obtener la lista para el SPINNER
  // Esto devolverá la lista en tiempo real. Si cambias un dato en la web,
  // el spinner y el mapa de la app se actualizan solos.
  Stream<QuerySnapshot> obtenerMunicipios() {
    return db
        .collection(municipio)
        .orderBy('nombre') // Para que en el Spinner salgan de la A a la Z
        .snapshots();
  }
}