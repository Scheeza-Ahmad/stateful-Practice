import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:sort/model/login_model.dart';
import 'package:sort/screens/profile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var namecontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  List<LoginModel> data = [];
  void logindata(LoginModel d) {
    data.add(d);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            controller: namecontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: 'name',
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: emailcontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: 'email',
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              var name = namecontroller.text;
              var email = emailcontroller.text;
              if (name.isNotEmpty && email.isNotEmpty) {
                var user = LoginModel(name: name, email: email);
                LoginModel.login = user;
              }
            },
            child: Text('Login'),
          ),
          TextButton(
            onPressed: () {
              Get.to(() => ProfileScreen());
            },
            child: Text('Profile'),
          ),
        ],
      ),
    );
  }
}
