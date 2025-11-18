import 'package:flutter/material.dart';
import 'map.dart'; // <--- Importa el archivo del mapa aquí

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GoogleMapWidget(),
    ),
  );
}
