import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:untitled4/pages/registerPage.dart';
import 'package:untitled4/widgets/left_side_cont.dart';
import 'package:untitled4/widgets/navbar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MapController _mapController = MapController();
  double currentZoom = 16.0;
  bool _isHovering = false;

  void _zoomIn() {
    setState(() {
      if (currentZoom < 18.0) {
        currentZoom++;
        _mapController.move(_mapController.center, currentZoom);
      }
    });
  }

  void _zoomOut() {
    setState(() {
      if (currentZoom > 1.0) {
        currentZoom--;
        _mapController.move(_mapController.center, currentZoom);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              center: LatLng(
                  41.2995, 69.2401), // Coordinates of Tashkent, Uzbekistan
              zoom: currentZoom,
              maxZoom: 18.0,
              minZoom: 10.0,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    "https://tile2.maps.2gis.com/tiles?x={x}&y={y}&z={z}&key=20b00dfd-8c84-4e44-a87c-002c81077c4e",
                userAgentPackageName: 'com.example.app',
              ),
              const MarkerLayer(
                  //markers: _markers,
                  ),
              const PolylineLayer(
                  //polylines: _polylines,
                  ),
            ],
          ),
          Positioned(
            top: 25,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height / 14,
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Dasyor Taxi",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                            fontWeight: FontWeight.bold)),
                    const Navbar(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterPage(onTap: () {}),
                          ),
                        );
                      },
                      child: MouseRegion(
                        onEnter: (_) {
                          setState(() {
                            _isHovering = true;
                          });
                        },
                        onExit: (_) {
                          setState(() {
                            _isHovering = false;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              Icons.login,
                              color: _isHovering ? Colors.red : Colors.black,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Kirish",
                              style: TextStyle(
                                color: _isHovering ? Colors.red : Colors.black,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height / 14 + 40, // Position the big container just below the "Dasyor Taxi" container
            left: 30, // Adjust left position as needed
            right: null, // Remove right property to avoid stretching to the right side
            bottom: 30,
            child: Container(
              width: MediaQuery.of(context).size.width *0.2, // Adjust width as needed (e.g., 20% of screen width)
              height: MediaQuery.of(context).size.height *0.6, // Adjust height as needed (e.g., 60% of screen height)
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const ContainerLeft(),
            ),
          ),
          Positioned(
            top: 250,
            right: 6,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.white,
                  heroTag: 'zoom_in',
                  onPressed: _zoomIn,
                  child: const Icon(
                    Icons.zoom_in,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8.0),
                FloatingActionButton(
                  backgroundColor: Colors.white,
                  heroTag: 'zoom_out',
                  onPressed: _zoomOut,
                  child: const Icon(
                    Icons.zoom_out,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
