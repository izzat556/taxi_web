import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:untitled4/pages/registerPage.dart';
import 'package:untitled4/responsive.dart';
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
              center: LatLng(41.2995, 69.2401), // Coordinates of Tashkent, Uzbekistan
              zoom: currentZoom,
              maxZoom: 18.0,
              minZoom: 10.0,
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile2.maps.2gis.com/tiles?x={x}&y={y}&z={z}&key=20b00dfd-8c84-4e44-a87c-002c81077c4e",
                userAgentPackageName: 'com.example.app',
              ),
              const MarkerLayer(), // Uncomment and use if markers are available
              const PolylineLayer(), // Uncomment and use if polylines are available
            ],
          ),
          ResponsiveLayout(
            mobileScreen: _buildMobileScreen(),
            tabletScreen: _buildTabletScreen(),
            desktopScreen: _buildDesktopScreen(),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height / 14 + 40,
            left: 30,
            right: null,
            bottom: 30,
            child: _buildResponsiveContainer(),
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
      drawer: ResponsiveLayout.isMobileScreen(context)
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: <Widget>[
                  const DrawerHeader(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                    ),
                    child: Text(
                      'Menu',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('Foydalanuvchilar'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.car_rental),
                    title: const Text('Haydovchilar'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.local_taxi),
                    title: const Text('Taksopark ulash'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            )
          : null,
    );
  }

  Widget _buildMobileScreen() {
    return Positioned(
      top: 25,
      left: 0,
      right: 0,
      child: Container(
        height: MediaQuery.of(context).size.height / 14,
        margin: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              ),
              const Expanded(
                child: Center(
                  child: Text(
                    "Dasyor Taxi",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterPage(),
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
    );
  }

  Widget _buildTabletScreen() {
    return Positioned(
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
              const Text(
                "Dasyor Taxi",
                style: TextStyle(
                    color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Expanded(child: Center(child: Navbar())),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterPage(),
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
    );
  }

  Widget _buildDesktopScreen() {
    return Positioned(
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
              const Text(
                "Dasyor Taxi",
                style: TextStyle(
                    color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const Expanded(child: Center(child: Navbar())),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterPage(),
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
    );
  }

  Widget _buildResponsiveContainer() {
    return Container(
      width: ResponsiveLayout.isMobileScreen(context)
          ? MediaQuery.of(context).size.width
          : 400,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: const Padding(
        padding: EdgeInsets.all(15.0),
        child: Row(
          children: [
            Expanded(child: ContainerLeft()),
          ],
        ),
      ),
    );
  }
}
