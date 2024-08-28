import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;



class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _carNumberController = TextEditingController();
  final TextEditingController _carModelController = TextEditingController();
  final TextEditingController _carColorController = TextEditingController();

  Future<void> _sendDriverData() async {
    final String phoneNumber = _phoneController.text;
    final String name = _nameController.text;
    final String cardNumber = _cardNumberController.text;
    final String carNumber = _carNumberController.text;
    final String carModel = _carModelController.text;
    final String carColor = _carColorController.text;
   /* 
   
    */
    // Отправляем данные на сервер
    final url = Uri.parse('http://94.158.50.248:1723/auth'); // Замените на URL вашего сервера
    final Map<String, dynamic> data = {
      'name': name,
      'phone_number': phoneNumber,
      'card_number': cardNumber,
      'car_number': carNumber,
      'car_model': carModel,
      'car_color': carColor,
    };

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        print('Data sent successfully: ${response.body}');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Данные успешно отправлены')),
        );

        // Отправляем SMS
        await _sendSMS(phoneNumber: phoneNumber, name: name);
      } else {
        print('Failed to send data: ${response.statusCode}');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ошибка отправки данных')),
        );
      }
    } catch (e) {
      print('Error sending data: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка: $e')),
      );
    }
  }

  Future<void> _sendSMS({required String phoneNumber, required String name}) async {
    final url = Uri.parse('https://send.smsxabar.uz/broker-api/send'); // URL API для отправки SMS

    // Логин и пароль для базовой аутентификации
    const String username = '1osontaksi'; // Замените на ваш логин
    const String password = 'y0s]c*P4c\$}V'; // Замените на ваш пароль

    final String basicAuth = 'Basic ' + base64Encode(utf8.encode('$username:$password'));

    final headers = {
      'Content-Type': 'application/json; charset=UTF-8',
      'Authorization': basicAuth,
    };

    final body = jsonEncode({
      'messages': [
        {
          'recipient': phoneNumber,
          'message-id': 'sms-${DateTime.now().millisecondsSinceEpoch}', // Уникальный идентификатор сообщения
          'sms': {
            'originator': '3700', // Замените на желаемый отправитель
            'ttl': '300',
            'content': {
              'text': 'Asssalom aleykum $name!, siz Dastyor taxi ilovasida haydovchi bo`ldingiz, tabriklaymiz '
            }
          }
        }
      ]
    });

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        print('SMS успешно отправлено');
      } else {
        print('Ошибка отправки SMS: ${response.statusCode}');
        print('Ответ сервера: ${response.body}');
      }
    } catch (e) {
      print('Ошибка отправки SMS: $e');
    }
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Введите данные'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Имя',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Номер телефона',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: _cardNumberController,
                decoration: const InputDecoration(
                  labelText: 'Номер карты',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: _carNumberController,
                decoration: const InputDecoration(
                  labelText: 'Номер автомобиля',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: _carModelController,
                decoration: const InputDecoration(
                  labelText: 'Модель автомобиля',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextField(
                controller: _carColorController,
                decoration: const InputDecoration(
                  labelText: 'Цвет автомобиля',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _sendDriverData,
                child: const Text('Отправить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}