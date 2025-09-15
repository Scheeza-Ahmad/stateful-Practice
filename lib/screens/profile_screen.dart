import 'package:flutter/material.dart';
import 'package:sort/model/login_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = LoginModel.login; // 👈 static se data uthaya

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: user == null
          ? const Center(child: Text("No user logged in"))
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${user.name}", style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text("Email: ${user.email}", style: const TextStyle(fontSize: 20)),
                ],
              ),
            ),
    );
  }
}
