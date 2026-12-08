import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapScreen extends StatefulWidget {
  const GoogleMapScreen({super.key});

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  /// map er sathe kaj korar jonno controller
  GoogleMapController? mapController;

  /// Dhaka er latitude, longitude
  static const LatLng dhaka = LatLng(23.8103, 90.4125);

  /// ekhon kon map layer dekhacche
  MapType mapType = MapType.normal;

  /// map e je marker gula dekhabe
  final Set<Marker> markers = {
    const Marker(
      markerId: MarkerId('dhaka'),
      position: dhaka,
      infoWindow: InfoWindow(title: 'Dhaka', snippet: 'Bangladesh'),
    ),
  };

  /// map e tap korle oi jaygay notun marker boshbe
  void addMarker(LatLng position) {
    setState(() {
      markers.add(
        Marker(
          markerId: const MarkerId('selected'),
          position: position,
          infoWindow: InfoWindow(
            title: 'Selected Location',
            snippet: '${position.latitude}, ${position.longitude}',
          ),
        ),
      );
    });
  }

  /// button click korle camera abar Dhaka te jabe
  void goToDhaka() {
    mapController?.animateCamera(CameraUpdate.newLatLngZoom(dhaka, 12));
  }

  /// camera ek step kache jabe
  void zoomIn() {
    mapController?.animateCamera(CameraUpdate.zoomIn());
  }

  /// camera ek step dure jabe
  void zoomOut() {
    mapController?.animateCamera(CameraUpdate.zoomOut());
  }

  /// menu theke map layer change hobe
  void changeMapType(MapType type) {
    setState(() => mapType = type);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Batch Google Map'),
        actions: [
          PopupMenuButton<MapType>(
            icon: const Icon(Icons.layers),
            tooltip: 'Map layer',
            initialValue: mapType,
            onSelected: changeMapType,
            itemBuilder: (context) => const [
              PopupMenuItem(value: MapType.normal, child: Text('Normal')),
              PopupMenuItem(value: MapType.satellite, child: Text('Satellite')),
              PopupMenuItem(value: MapType.terrain, child: Text('Terrain')),
              PopupMenuItem(value: MapType.hybrid, child: Text('Hybrid')),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            /// screen open hole map prothome ekhane thakbe
            initialCameraPosition: const CameraPosition(
              target: dhaka,
              zoom: 12,
            ),
            onMapCreated: (controller) => mapController = controller,
            mapType: mapType,
            markers: markers,
            onTap: addMarker,
            myLocationButtonEnabled: false,

            /// Android er default zoom button off, nijer button use korbo
            zoomControlsEnabled: false,
          ),

          /// zoom in, zoom out button
          Positioned(
            right: 16,
            bottom: 48,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'zoomIn',
                  tooltip: 'Zoom in',
                  onPressed: zoomIn,
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 8),
                FloatingActionButton.small(
                  heroTag: 'zoomOut',
                  tooltip: 'Zoom out',
                  onPressed: zoomOut,
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: goToDhaka,
        child: const Icon(Icons.location_city),
      ),
    );
  }
}
