import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Importe o novo pacote de ícones
import 'package:material_symbols_icons/symbols.dart';
import 'gradient_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; // Controla o item selecionado na barra de navegação

  // Função para lidar com o toque nos ícones da barra de navegação
  void _onItemTapped(int index) {
    if (index == 4) {
      // Lógica de logout: volta para a tela de boas-vindas
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      body: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.center, // Alinhamento centralizado
              children: [
                const SizedBox(
                    height: 50), // Espaço aumentado para descer o conteúdo
                Center(
                  child: Image.asset(
                    'imagens/logo.png',
                    height: 40,
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Container(
                    height: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 20.0),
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
                ),
                const SizedBox(height: 40),
                Text(
                  'Últimas Atualizações',
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Versão: 1.0',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 24),
                _buildUpdateItem(
                    'Implementação dos chats de user-to-user e transcrição de videoaula.'),
                const SizedBox(height: 16),
                _buildUpdateItem(
                    'Agente de IA treinado para ajudar os alunos e também professores.'),
                const SizedBox(height: 40),
                Text(
                  'Sobre',
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'O Educa+ conecta estudantes a materiais de estudo confiáveis, todos cuidadosamente verificados e selecionados por professores para garantir um aprendizado eficaz.',
                  textAlign: TextAlign.center, // Texto centralizado
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/chat');
                    },
                    child: const Text('Conversar com o EducaBot'),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Substituindo o BottomNavigationBar padrão por um widget customizado
        bottomNavigationBar: _buildCustomBottomNavBar(),
      ),
    );
  }

  // Widget que constrói a barra de navegação customizada
  Widget _buildCustomBottomNavBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Divisor com gradiente
        Container(
          height: 2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                Theme.of(context).primaryColor,
                Theme.of(context).primaryColor,
                Colors.transparent,
              ],
              stops: const [0.0, 0.1, 0.9, 1.0],
            ),
          ),
        ),
        // Container da barra de navegação
        Container(
          // Padding ajustado para subir os ícones e distanciá-los do fundo
          padding:
              const EdgeInsets.only(top: 8.0, bottom: 12.0, left: 16.0, right: 16.0),
          color: const Color(0xff0c0822),
          child: Row(
            children: <Widget>[
              // Grupo da Esquerda
              _buildNavItem(Symbols.home, 'Início', 0),
              const SizedBox(width: 16),
              // Ícone do robô atualizado
              _buildNavItem(Symbols.robot_2, 'Bot', 1),

              const Spacer(), // O Spacer ocupa o espaço vazio, empurrando os ícones

              // Ícone do Meio atualizado
              _buildNavItem(Symbols.newsstand, 'Matérias', 2),

              const Spacer(), // O Spacer ocupa o espaço vazio, empurrando os ícones

              // Grupo da Direita
              _buildNavItem(Symbols.account_circle, 'Perfil', 3),
              const SizedBox(width: 16),
              _buildNavItem(Symbols.logout, 'Sair', 4),
            ],
          ),
        ),
      ],
    );
  }

  // Widget auxiliar para criar cada ícone de navegação
  Widget _buildNavItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        weight: 600.0, // Deixa o ícone em negrito
      ),
      iconSize: 38, // Tamanho do ícone aumentado
      color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
      onPressed: () => _onItemTapped(index),
      tooltip: label, // Adiciona um tooltip para acessibilidade
    );
  }

  // Widget auxiliar para criar os itens da lista de atualizações
  Widget _buildUpdateItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '• ',
          style: TextStyle(
              fontSize: 16, color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 16, color: Colors.white70, height: 1.5),
          ),
        ),
      ],
    );
  }
}

