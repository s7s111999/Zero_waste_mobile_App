import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class map_page extends StatefulWidget {
  const map_page({super.key});

  @override
  State<map_page> createState() => _MapPageState();
}

class _MapPageState extends State<map_page> {
  static const LatLng destinationLatLng = LatLng(29.99316026422081,
      31.311442897776715); // Updated MTI University location, Cairo  ,
  LatLng? userLatLng;
  List<LatLng> routePoints = [];

  @override
  void initState() {
    super.initState();
    _determinePosition().then((position) {
      final current = LatLng(position.latitude, position.longitude);
      setState(() => userLatLng = current);
      _fetchRoute(current, destinationLatLng);
    });
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings(); // Prompt to enable
      throw Exception("Location services are disabled.");
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permissions are permanently denied.");
      }
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final url =
        'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final coords = data['routes'][0]['geometry']['coordinates'];
      final polylinePoints =
          coords.map<LatLng>((coord) => LatLng(coord[1], coord[0])).toList();
      setState(() => routePoints = polylinePoints);
    } else {
      throw Exception("Failed to load route");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(" Location"),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: destinationLatLng,
              initialZoom: 14,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.myapp',
              ),
              if (userLatLng != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: userLatLng!,
                      width: 60,
                      height: 60,
                      child: const Icon(Icons.person_pin_circle,
                          size: 40, color: Colors.blue),
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: destinationLatLng,
                    width: 60,
                    height: 60,
                    child: const Icon(Icons.location_on,
                        size: 40, color: Colors.red),
                  ),
                ],
              ),
              if (routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: routePoints,
                      strokeWidth: 5.0,
                      color: Colors.blueAccent,
                    ),
                  ],
                ),
            ],
          ),
          // Background Decorations
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
