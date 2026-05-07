import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // <--- AGREGA ESTO
import 'screens/home_screen.dart';

void main() async {
  // Asegura que los servicios de Flutter estén listos
  WidgetsFlutterBinding.ensureInitialized();

  // BLOQUEA LA ORIENTACIÓN A HORIZONTAL
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Código de Lumen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const GameHomeScreen(),
    );
  }
}
