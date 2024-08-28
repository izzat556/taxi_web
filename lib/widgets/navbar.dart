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
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine the layout based on screen width
        if (constraints.maxWidth >= 1200) {
          // Desktop layout
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _buildNavbarItems(),
          );
        } else if (constraints.maxWidth >= 800) {
          // Tablet layout
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _buildNavbarItems(fontSize: 16, spacing: 8),
          );
        } else {
          // Mobile layout
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _buildNavbarItems(fontSize: 14, spacing: 4),
          );
        }
      },
    );
  }

  // Build the navbar items with optional parameters for font size and spacing
  List<Widget> _buildNavbarItems({double fontSize = 18, double spacing = 12}) {
    return _hoverStates.keys.map((title) {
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
            padding: EdgeInsets.symmetric(horizontal: spacing),
            child: Text(
              title,
              style: TextStyle(
                color: _hoverStates[title]! ? Colors.red : Colors.black,
                fontSize: fontSize,
              ),
            ),
          ),
        ),
      );
    }).toList();
  }
}
