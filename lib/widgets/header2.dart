import 'package:flutter/material.dart';

class Header2 extends StatefulWidget {
  const Header2({Key? key}) : super(key: key);

  @override
  _Header2State createState() => _Header2State();
}

class _Header2State extends State<Header2> {
  int _selectedIndex = 0;

  static const List<String> _pageTitles = [
    'Dashboard',
    'Logs',
    'Logs by Driver',
    'Trackings',
    'Unidentified Logs',
    'Offline Logs',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: BottomNavigationBar(
          backgroundColor: const Color.fromARGB(255, 2, 61, 110),
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.black,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: List.generate(
            _pageTitles.length,
            (index) => BottomNavigationBarItem(
              label: _pageTitles[index],
              icon: Icon(Icons.navigate_next),
            ),
          ),
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Handle navigation based on index
  }
}
