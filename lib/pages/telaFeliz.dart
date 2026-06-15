import 'package:flutter/material.dart';

class TelaFeliz extends StatefulWidget {
  const TelaFeliz({super.key});

  @override
  State<TelaFeliz> createState() {
    return _TelaFeliz();
  }
}

class _TelaFeliz extends State<TelaFeliz> {
  bool visivel = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Feliz'),
      ),

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.mood,
                size: 80,
                color: Color.fromARGB(255, 239, 243, 15),
              ),

              const SizedBox(height: 20),

              const Text(
                'Feliz',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Hoje estou feliz!',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              AnimatedOpacity(
                opacity: visivel ? 1.0 : 0.0,//Anima a visibilidade do widget
                duration: const Duration(seconds: 1),// duração da animação
                child: Container(//container ou componente que vai mudar a opacidade
                  width: 260,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 239, 243, 15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Você escolheu o humor Feliz.Que bom ver essa energia positiva!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    visivel = !visivel;
                  });
                },
                icon: const Icon(Icons.visibility),
                label: const Text('Clique para ver o texto surpresa'),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text('Voltar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}