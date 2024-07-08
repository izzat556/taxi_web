import 'package:flutter/cupertino.dart';
import 'package:untitled4/pages/registerPage.dart';

import 'loginPage.dart';


class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  bool showLoginPage = true;

  void toggleScreen() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return  LoginPage(onTap:toggleScreen);///it will direct to LoginPage and passes a function toggleScreen
    }
    else {
      return  RegisterPage(onTap:toggleScreen);
    }
  }
}
