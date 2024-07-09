import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService{

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore =FirebaseFirestore.instance;

  ///get current user credentials
  User? getCurrentUser(){
    return auth.currentUser;
  }
  ///function to save user data into "Users" collection in database
  Future<UserCredential> signInWithEmailAndPassword(String email,String password)async{
    try{
      /// this method generates user credentials by email and password
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      ///method to save user data into "Users" collection in database
      firestore.collection("Drivers").doc(email).set(
          {
            "uid":userCredential.user!.uid,
            "email":email,
          }
      );
      return userCredential;

    }on FirebaseAuthException catch(e){
      throw Exception(e);
    }
  }
  Future<UserCredential>signUPWithEmailAndPassword(String email,String password, String phone_number,
      String name, String car_number, String car_model, String car_class, String card_number)async{
    try{
      UserCredential userCredential =
      await auth.createUserWithEmailAndPassword(
          email: email,
          password: password

      );
      //user info
      firestore.collection("Drivers").doc(email).set(
          {
            "uid":userCredential.user!.uid,
            "email":email,
            "phone_number":phone_number,
            "name": name,
            "car_number": car_number,
            "car_model": car_model,
            "car_class": car_class,
            "card_number": card_number
          }
      );

      return userCredential;
    }on FirebaseException catch(e){
      throw Exception(e.code);
    }
  }
  //sign out
  Future<void> signOut()async{
    return await auth.signOut();
  }

}