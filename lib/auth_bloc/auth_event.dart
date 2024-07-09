class AuthEvent{}

class LoginEvent extends AuthEvent{
  late String email;
  late String password;
  LoginEvent({required this.email, required this.password});
}

class SignUpEvent extends AuthEvent{
  late String email;
  late String password;
  late String confrimPassword;
  late String phone_number;
  late String name;
  late String car_number;
  late String car_model;
  late String car_class;
  late String card_number;
  SignUpEvent({required this.email,required this.password,required this.confrimPassword,
    required this.phone_number, required this.name, required this.car_number, required this.car_model,
    required this.car_class, required this.card_number });
}
