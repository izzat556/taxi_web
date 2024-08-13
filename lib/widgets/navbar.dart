import 'package:flutter/material.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  // Track hover state for each item
  final Map<String, bool> _hoverStates = {
    "Foydalanuvchilar": false,
    "Haydovchilar": false,
    "Taksopark ulash": false,
  };

  // Handle tap gestures
  void _onTap(String title) {
    // Handle navigation or any action here
    print("Tapped on: $title");
    // Example: Navigator.push(context, MaterialPageRoute(builder: (context) => YourPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _hoverStates.keys.map((title) {
        return GestureDetector(
          onTap: () => _onTap(title),
          child: MouseRegion(
            onEnter: (_) {
              setState(() {
                _hoverStates[title] = true;
              });
            },
            onExit: (_) {
              setState(() {
                _hoverStates[title] = false;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0), // Adjust horizontal padding for spacing
              child: Text(
                title,
                style: TextStyle(
                  color: _hoverStates[title]! ? Colors.red : Colors.black,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
