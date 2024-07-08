import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/pages/auth_gate.dart';

import 'auth_bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: FirebaseOptions(
      apiKey: "AIzaSyAwGzw1UTA6h6-6Bs0s1AYd1FiWRFWrsFI",
      authDomain: "driver-taxi-8a399.firebaseapp.com",
      projectId: "driver-taxi-8a399",
      storageBucket: "driver-taxi-8a399.appspot.com",
      messagingSenderId: "245806283194",
      appId: "1:245806283194:web:f1d2d155b8f88f506fc583"
  )
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers:
    [

      BlocProvider<AuthBloc>(
        create: (BuildContext context) => AuthBloc(),
      ),

    ],
      child:MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
        ),
        home:  AuthGate(),
      ),
    );
  }
}


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("fdfef"),
      ),
    );
  }
}
