import 'package:flutter/material.dart';

class NewScreen extends StatelessWidget {
  final String username;
  const NewScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(" $username!"),
      ),
    );
  }
}