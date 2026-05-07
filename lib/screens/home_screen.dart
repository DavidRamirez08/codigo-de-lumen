import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../widgets/menu_button.dart';
import 'game_screen.dart';

class GameHomeScreen extends StatelessWidget {
  const GameHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. EL FONDO
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/background.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. EL BOTÓN DE CONFIGURACIÓN
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: const Icon(Icons.settings, color: Colors.white, size: 40),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      backgroundColor: Colors.black87,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: Colors.orange, width: 2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: const Text(
                        'CONFIGURACIÓN',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign
                            .center, // CORREGIDO: TextAlign.center en minúsculas
                      ),
                      content: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Sonido: 100%',
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Música: 100%',
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Versión: 0.1 (Beta)',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'CERRAR',
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              style: IconButton.styleFrom(
                backgroundColor: Colors.black26,
                shape: const CircleBorder(),
              ),
            ),
          ),

          // 3. LOS BOTONES CENTRALES
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Código de Lumen',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                      letterSpacing: 2.0,
                      shadows: [
                        Shadow(offset: Offset(3.0, 3.0), color: Colors.black),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),

                  // BOTÓN PLAY
                  MenuButton(
                    text: 'PLAY',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const GameScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // BOTÓN EXIT
                  MenuButton(
                    text: 'EXIT',
                    onPressed: () {
                      SystemNavigator.pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
