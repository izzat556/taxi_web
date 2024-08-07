import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/pages/HomePage.dart';
import 'auth_bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: FirebaseOptions(
        apiKey: "AIzaSyDhDxEbWzI4xeZf9qgJNSAMEpDeYUPXsLM",
        authDomain: "taxi-b190a.firebaseapp.com",
        projectId: "taxi-b190a",
        storageBucket: "taxi-b190a.appspot.com",
        messagingSenderId: "231135592641",
        appId: "1:231135592641:web:244e8f4cdf811e871f1440",
        measurementId: "G-251797S6JB"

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
        home:  HomePage(),
      ),
    );
  }
}


