import 'package:flutter/material.dart';
import 'menu_button.dart';

class PauseOverlay extends StatelessWidget {
  final VoidCallback onResume;

  const PauseOverlay({super.key, required this.onResume});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orange, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'PAUSA',
              style: TextStyle(color: Colors.white, fontSize: 30),
            ),
            const SizedBox(height: 30),
            MenuButton(text: 'CONTINUAR', onPressed: onResume),
            const SizedBox(height: 15),
            MenuButton(text: 'SALIR', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}
