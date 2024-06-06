import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35,vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Container at the start
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.grey[200],
            ),
            padding: const EdgeInsets.all(16.0),
            width: 400, // Set a fixed width for the search container
            child: const Row(
              children: [
                Icon(Icons.search),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Container in the middle
          Container(
             decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.grey[200],
            ),
            height: 80,
            width: 400, // Set a fixed width for the middle container
            padding: const EdgeInsets.all(16.0),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('0       ON',style: TextStyle(color: Colors.blue),),
                Text('0       DR',style: TextStyle(color: Colors.green),),
                Text('0       OFF',style: TextStyle(color: Colors.grey),),
                Text('0       SB',style: TextStyle(color: Colors.yellow),),
                Text('0       YM',style: TextStyle(color: Colors.greenAccent),),
              ],
            ),
          ),

          // Column with icon and text at the end
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.sunny),
              Text(
                'Sunny',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Sun'),
            ],
          ),
        ],
      ),
    );
  }
}
