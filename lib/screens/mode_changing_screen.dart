import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:sort/screens/counter_screen.dart';
import 'package:sort/screens/login_screen.dart';

class ModeChangingScreen extends StatefulWidget {
  const ModeChangingScreen({super.key});

  @override
  State<ModeChangingScreen> createState() => _ModeChangingScreenState();
}

class _ModeChangingScreenState extends State<ModeChangingScreen> {
  bool mode = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mode ? Colors.blue : Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextButton(
            onPressed: () {
              setState(() {
                mode = !mode;
              });
            },
            child: Text('Change Mode'),
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Get.to(() => CounterScreen());
            },
            child: Text('Counter Page'),
          ),
          TextButton(
            onPressed: () {
              Get.to(() => LoginScreen());
            },
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}
