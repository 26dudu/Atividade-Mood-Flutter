import 'package:flutter/material.dart';
import 'package:mood/pages/telaCalmo.dart';
import 'package:mood/pages/telaTriste.dart';
import '../widgets/card.dart';
import 'telaFeliz.dart';
import 'telaAnimado.dart';


class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ícones',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.only(top: 16, bottom: 32),
        children: [

          cardIcone(
            titulo: 'Feliz',
            textoBotao: 'Clique aqui se você estiver Feliz',
            cor: Color.fromARGB(255, 239, 243, 15),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaFeliz()),
              );
            },
          ),

          
          cardIcone(
            titulo: 'Triste',
            textoBotao: 'Clique aqui se você estiver Triste',
            cor: Color.fromARGB(255, 14, 22, 141),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaTriste()),
              );
            },
          ),

          cardIcone(
            titulo: 'Animado',
            textoBotao: 'Clique aqui se você estiver Animado',
            cor: const Color.fromARGB(255, 240, 170, 19),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaAnimado()),
              );
            },
          ),

 
          cardIcone(
            titulo: 'Calmo',
            textoBotao: 'Clique aqui se você estiver Calmo',
            cor: const Color(0xFF039BE5),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TelaCalmo()),
              );
            },
          ),
        ],
      ),
    );
  }
}