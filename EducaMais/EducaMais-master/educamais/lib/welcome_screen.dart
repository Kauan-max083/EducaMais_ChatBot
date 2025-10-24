import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'gradient_background.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Logo e divisor
              Image.asset(
                'imagens/logo.png',
                height: 30, // Tamanho da logo ajustado para 30
              ),
              const SizedBox(height: 30), // Espaço aumentado entre logo e divisor
              Container(
                height: 2,
                margin: const EdgeInsets.symmetric(horizontal: 40.0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Theme.of(context).primaryColor,
                      Theme.of(context).primaryColor,
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.3, 0.7, 1.0],
                  ),
                ),
              ),

              // Espaçador reduzido para mover o texto para cima
              const Spacer(flex: 2),

              // Título de boas-vindas posicionado mais acima
              Text(
                'Welcome,\nBem-vindo,\nBenvenuto,\nBienvenido,\n歡迎',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),

              // Espaçador aumentado para compensar e manter a posição do login
              const Spacer(flex: 2),

              // Conteúdo de login mantido na parte inferior
              const Text(
                'Faça seu login para continuar',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: const Text('Acessar'),
                ),
              ),

              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

