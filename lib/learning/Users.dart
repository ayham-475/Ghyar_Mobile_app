import 'package:flutter/material.dart';

class Users extends StatelessWidget {
  Users({super.key});

  final List users = [
  {"name": "ahmed", "age": 20},
  {"name": "ahmed", "age": 20},
  {"name": "ahmed", "age": 20},
  {"name": "ahmed", "age": 20},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users"),
      ),
      body: ListView.builder(
        itemCount: users.length, // Added itemCount
        itemBuilder: (context, idx) {
          return Card(

            child: ListTile(
              title: Text(users[idx]["name"]),
              subtitle: Text(users[idx]["age"].toString()), // Converted int to String
            ),
          );
        },
      ),
    );
  }
} // Added closing brace for Users class