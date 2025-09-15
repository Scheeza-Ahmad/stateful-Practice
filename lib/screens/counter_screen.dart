import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:sort/screens/fruit_screen.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextButton(
            onPressed: () {
              setState(() {
                count += 1;
              });
            },
            child: Text('Increment'),
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              setState(() {
                count -= 1;
              });
            },
            child: Text('Decrement'),
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              setState(() {
                count = 0;
              });
            },
            child: Text('Reset'),
          ),
          SizedBox(height: 20),
          Text('The value of count is : $count'),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Get.to(() => FruitScreen());
            },
            child: Text('Fruit screen'),
          ),
        ],
      ),
    );
  }
}
