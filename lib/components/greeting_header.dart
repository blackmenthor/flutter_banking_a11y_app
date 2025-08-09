import 'package:flutter/material.dart';

class GreetingHeader extends StatelessWidget {
  final String userName;
  final String greeting;

  const GreetingHeader({
    super.key,
    required this.userName,
    this.greeting = 'Selamat siang',
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      label: 'Welcome message',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        alignment: Alignment.centerLeft,
        child: Text(
          '$greeting, $userName !',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[800],
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}