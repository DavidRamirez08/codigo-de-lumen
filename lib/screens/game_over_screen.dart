import 'package:flutter/material.dart';
import '../widgets/menu_button.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(
        0.9,
      ), // Fondo oscuro estilo glitch
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'SISTEMA CORRUPTO',
              style: TextStyle(
                fontSize: 40,
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(blurRadius: 10, color: Colors.red)],
              ),
            ),
            const SizedBox(height: 50),
            MenuButton(
              text: 'REINTENTAR',
              onPressed: () {
                // Aquí irá la lógica para reiniciar el nivel
              },
            ),
            const SizedBox(height: 20),
            MenuButton(
              text: 'MENÚ PRINCIPAL',
              onPressed: () {
                Navigator.pop(context); // Regresa al inicio
              },
            ),
          ],
        ),
      ),
    );
  }
}
