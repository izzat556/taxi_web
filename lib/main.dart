import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta_seo/meta_seo.dart';
import 'package:untitled4/pages/HomePage.dart';
import 'auth_bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options: const FirebaseOptions(
  apiKey: "AIzaSyAwGzw1UTA6h6-6Bs0s1AYd1FiWRFWrsFI",
  authDomain: "driver-taxi-8a399.firebaseapp.com",
  databaseURL: "https://driver-taxi-8a399-default-rtdb.firebaseio.com",
  projectId: "driver-taxi-8a399",
  storageBucket: "driver-taxi-8a399.appspot.com",
  messagingSenderId: "245806283194",
  appId: "1:245806283194:web:f1d2d155b8f88f506fc583"));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
        // Add SEO metadata for the smart house website
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (BuildContext context) => AuthBloc(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(),
        home: const HomePage(),
      ),
    );
  }
}


class SmartHouseHomePage extends StatelessWidget {
  const SmartHouseHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Add SEO metadata for the smart house website
    if (kIsWeb) {
      MetaSEO meta = MetaSEO();
      meta.author(author: 'Smart House Solutions');
      meta.description(description: 'Control and monitor your smart home with ease. Manage lights, security, HVAC, and more from anywhere.');
      meta.keywords(keywords: 'Smart House, Home Automation, IoT, Smart Home, Security, HVAC, Lighting Control');
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart House Control'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Text(
                'Smart House Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.lightbulb_outline),
              title: const Text('Lights'),
              onTap: () {
                // Handle Lights navigation
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('Security'),
              onTap: () {
                // Handle Security navigation
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.thermostat_outlined),
              title: const Text('HVAC'),
              onTap: () {
                // Handle HVAC navigation
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),
              onTap: () {
                // Handle Settings navigation
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Welcome to Your Smart Home',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Manage all your devices from one place.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.lightbulb_outline),
              label: const Text('Control Lights'),
              onPressed: () {
                // Implement light control logic
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.lock_outline),
              label: const Text('Check Security'),
              onPressed: () {
                // Implement security check logic
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.thermostat_outlined),
              label: const Text('Adjust HVAC'),
              onPressed: () {
                // Implement HVAC adjustment logic
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
