// ignore: file_names
// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth_bloc/auth_bloc.dart';
import '../auth_bloc/auth_event.dart';
import '../auth_bloc/auth_state.dart';
import '../widgets/myButton.dart';
import '../widgets/mytextField.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;
  const RegisterPage({super.key,required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}
final confirmPasswordController = TextEditingController();
final emailController = TextEditingController();
final passwordController = TextEditingController();
final phone_number = TextEditingController();
final name = TextEditingController();
final card_number = TextEditingController();
final car_model = TextEditingController();
final car_number = TextEditingController();
final car_class = TextEditingController();

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              child:  BlocListener<AuthBloc, AuthState>(
                child: const SizedBox.shrink(),
                listener: (context, state) {
                  if(state is ConfirmPasswordError){
                    showDialog(
                      context: context,
                      builder: (context) => const AlertDialog(
                        title: Text("Password don't match"),
                      ),
                    );
                  }
                  else if(state is ErrorState){
                    showDialog(
                      context: context,
                      builder: (context) => const AlertDialog(
                        title: Text("account not created there is error or account has already been registered"),
                      ),
                    );
                  }
                  else if( state is AccountCreatedState){
                    confirmPasswordController.clear();
                    emailController.clear();
                    passwordController.clear();
                    phone_number.clear();
                    name.clear();
                    card_number.clear();
                    car_model.clear();
                    car_number.clear();
                    car_class.clear();
                    showDialog(context: context, builder: (context)=>
                        AlertDialog(
                          title: Text(
                          state.success_message
                          )
                          )
                    );}
                },
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                    
                        MyTextField(
                          hintText: 'Email',
                          obscureText: false,
                          controller: emailController,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Password",
                          obscureText: true,
                          controller: passwordController,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Confirm Password",
                          obscureText: true,
                          controller: confirmPasswordController,
                        ),
                        MyTextField(
                          hintText: "Phone number",
                          obscureText: false,
                          controller: phone_number,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Name",
                          obscureText: false,
                          controller: name,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Car number",
                          obscureText: false,
                          controller: car_number,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Car model",
                          obscureText: false,
                          controller: car_model,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Car class",
                          obscureText: false,
                          controller: car_class,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        MyTextField(
                          hintText: "Card number",
                          obscureText: false,
                          controller: card_number,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                        MyButton(
                          text: "Sign in",
                          onTap: (){
                            setState(() {///emitting SignUpEvent
                              BlocProvider.of<AuthBloc>(context).add(SignUpEvent(
                                  email: emailController.text, password: passwordController.text,
                                  confrimPassword: confirmPasswordController.text,
                                phone_number: phone_number.text,
                                name: name.text,
                                car_number: car_number.text,
                                car_model: car_model.text,
                                car_class: car_class.text,
                                card_number: card_number.text
                    
                              ));
                            });
                          },
                        ),
                    
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
