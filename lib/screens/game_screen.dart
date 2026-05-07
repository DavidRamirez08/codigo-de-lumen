import 'package:flutter/material.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          'AQUÍ IRÁ EL REINO DE VARIABLES',
          style: TextStyle(color: Colors.green, fontSize: 24),
        ),
      ),
    );
  }
}
