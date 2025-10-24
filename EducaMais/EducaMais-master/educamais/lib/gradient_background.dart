import 'package:flutter/material.dart';

// Este widget agora cria o Scaffold, garantindo o fundo transparente.
class GradientBackground extends StatelessWidget {
  // Em vez de 'child', agora ele aceita um 'body' para o Scaffold.
  final Widget body;

  const GradientBackground({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      // A decoração com o gradiente.
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2D0727), // rosa escuro do topo
            Color(0xFF2D0727), // mantém o rosa por mais área
            Color(0xFF0C0822), // roxo profundo na base
          ],
          stops: [0.0, 0.40, 1.0], // ~40% da tela com o tom rosa
        ),
      ),
      // O Scaffold é construído aqui dentro, com a transparência garantida.
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: body,
      ),
    );
  }
}

