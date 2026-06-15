import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:mood/pages/telaPrincipal.dart';



void main() {//inicio do programa
  runApp(
    DevicePreview(//consegui vizualizar o cllr
    builder: (context) => MeuApp(),
    )
  );
}
  

class MeuApp extends StatelessWidget {//tipo estatico
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(//configurar app
      debugShowCheckedModeBanner: false,

      theme: ThemeData(//tema geral
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          secondary: Colors.amber,
        ),
      ),

      home: const TelaHome(),//priemira tela do app
    );
  }
}