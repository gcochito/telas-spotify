import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white, // fundo branco
        body: Center(
          child: Image.asset(
            'assets/logo.png', // caminho da imagem
            width: 200, // tamanho da imagem
          ),
        ),
      ),
    );
  }
}