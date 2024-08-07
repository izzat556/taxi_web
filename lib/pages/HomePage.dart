import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled4/pages/registerPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("homeeeeeeeeeeeeeee"),
            ElevatedButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RegisterPage(onTap: (){})),
              );
            }, child: Text(
              "register new driver"
            )
            )
          ]
        ),
      ),
    );
  }
}
