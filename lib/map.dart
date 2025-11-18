import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// Este es el widget principal que contendrá el mapa.
// Es un StatefulWidget para poder gestionar el estado del mapa.
class GoogleMapWidget extends StatefulWidget {
  const GoogleMapWidget({super.key});

  @override
  State<GoogleMapWidget> createState() => _GoogleMapWidgetState();
}

class _GoogleMapWidgetState extends State<GoogleMapWidget> {
  // El controlador del mapa. Se inicializa cuando el mapa es creado.
  late GoogleMapController mapController;

  // Latitud y longitud inicial para el centro del mapa.
  // Puedes cambiar estas coordenadas a la ubicación que desees.
  static const LatLng _center = LatLng(-32.302566, -58.072655); //PAYSANDU

  // Función que se llama cuando el mapa ha sido creado.
  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      // title: const Text('Seguimiento de Vehículos'),
      //backgroundColor: Colors.blue[700],
      // ),
      body: Stack(
        children: [
          // Widget de Google Maps.
          GoogleMap(
            // Setea el tipo de mapa (normal, satélite, etc.).
            mapType: MapType.terrain,
            // Establece la posición inicial de la cámara del mapa.
            initialCameraPosition: const CameraPosition(
              target: _center,
              zoom: 11.0, // Nivel de zoom inicial
            ),
            // Callback que se ejecuta cuando el mapa está listo.
            onMapCreated: _onMapCreated,
            // Deshabilita los controles de zoom por defecto.
            zoomControlsEnabled: false,
            // Habilita los controles de gestos de la brújula y el tilt.
            compassEnabled: true,
            tiltGesturesEnabled: true,
            // Habilita el botón de ubicación en el mapa.
            myLocationButtonEnabled: true,
            myLocationEnabled: true,
          ),
          // Puedes agregar otros widgets encima del mapa, como un botón flotante,
          // un campo de búsqueda, etc.
          // Por ejemplo, para un botón de zoom:
          Padding(
            padding: const EdgeInsets.only(top: 50.0, right: 20),
            child: Align(
              alignment: Alignment.topRight,
              child: Column(
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      mapController.animateCamera(CameraUpdate.zoomIn());
                    },
                    materialTapTargetSize: MaterialTapTargetSize.padded,
                    backgroundColor: const Color.fromARGB(255, 3, 0, 73),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                  const SizedBox(height: 16.0),
                  FloatingActionButton(
                    onPressed: () {
                      mapController.animateCamera(CameraUpdate.zoomOut());
                    },
                    materialTapTargetSize: MaterialTapTargetSize.padded,
                    backgroundColor: const Color.fromARGB(255, 3, 0, 73),
                    child: const Icon(Icons.remove, color: Colors.white),
                  ),
                  const SizedBox(height: 16.0),
                  FloatingActionButton(
                    onPressed: () {
                      mapController.animateCamera(CameraUpdate.zoomOut());
                    },
                    materialTapTargetSize: MaterialTapTargetSize.padded,
                    backgroundColor: const Color.fromARGB(255, 0, 196, 16),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
