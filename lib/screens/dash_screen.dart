import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/header2.dart';
import '../widgets/sidebar.dart';
import 'package:flutter_map/flutter_map.dart'; // Ensure you import flutter_map
import 'package:latlong2/latlong.dart'; // Import latlong package for LatLng

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MapController _mapController = MapController(); // Initialize MapController
    final bounds = LatLngBounds(
        LatLng(0.0522, 0.2437),
        LatLng(180.0522, 180.2437)
    );
    FitBoundsOptions _buildMapFitBoundsOptions() {
      const padding = 50.0;
      return FitBoundsOptions(
        padding: EdgeInsets.only(
          left: padding,
          top: padding ,
          right: padding,
          bottom: padding,
        ),
      );//tg4tg4etget4g4g54tvrfvfr
    }

    return Scaffold(/////gr4ghruibgruigh24grhvbrfb
      body: Stack(
        children: [
          Row(
            children: [
              const Sidebar(),
              Expanded(
                child: Column(
                  children: [
                    Header(),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30),
                      child: Divider(color: Colors.grey),
                    ),
                    const Header2(),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        child: Stack(
                          children: [
                            FlutterMap(
                              mapController: _mapController,
                              options: MapOptions(
                                bounds: bounds,
                                boundsOptions: FitBoundsOptions(
                                ),
                              ),
                              nonRotatedChildren: [
                                TileLayer(
                                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                ),
                                 MarkerLayer(
                                  markers: [
                                    Marker(//tertertrwt
                                      width: 170,
                                      height: 170,//
                                      builder: (context) => const Icon(
                                        Icons.location_pin,color: Colors.red,size: 70,
                                      ), point: LatLng(41.0522, 62.2437),

                                    )
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
