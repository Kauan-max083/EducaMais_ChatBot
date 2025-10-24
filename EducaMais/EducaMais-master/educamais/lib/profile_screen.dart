import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'gradient_background.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Controladores para os campos de texto
  final _nomeController = TextEditingController();
  final _matriculaController = TextEditingController();
  final _senhaAtualController = TextEditingController();
  final _novaSenhaController = TextEditingController();

  bool _obscureSenhaAtual = true;
  bool _obscureNovaSenha = true;

  Map<String, dynamic>? _userData;

  // Este método é chamado uma vez quando o widget é inserido na árvore de widgets.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Obtém os dados do utilizador passados da tela de login/home
    final user = ModalRoute.of(context)?.settings.arguments;
    if (user is Map<String, dynamic>) {
      _userData = user;
      _nomeController.text = _userData?['nome'] ?? 'Nome não encontrado';
      _matriculaController.text =
          _userData?['matricula'] ?? 'Matrícula não encontrada';
    }
  }

  Future<void> _mudarSenha() async {
    final senhaAtual = _senhaAtualController.text;
    final novaSenha = _novaSenhaController.text;
    final user = _userData;

    if (user == null) {
      _mostrarAviso('Dados do utilizador não encontrados.', Colors.red.shade400);
      return;
    }

    // Validações
    if (senhaAtual.isEmpty || novaSenha.isEmpty) {
      _mostrarAviso('Por favor, preencha ambos os campos de senha.', Colors.red.shade400);
      return;
    }
    if (user['senha'] != senhaAtual) {
      _mostrarAviso('A senha atual está incorreta.', Colors.red.shade400);
      return;
    }
    if (novaSenha.length < 6) {
      _mostrarAviso('A nova senha deve ter no mínimo 6 dígitos.', Colors.red.shade400);
      return;
    }

    // Envia a requisição para atualizar a senha no servidor
    final response = await http.patch(
      Uri.parse('http://localhost:3000/users/${user['id']}'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'senha': novaSenha,
      }),
    );

    if (response.statusCode == 200) {
      _mostrarAviso('Senha alterada com sucesso!', Colors.green.shade400);
      _senhaAtualController.clear();
      _novaSenhaController.clear();
      // Atualiza os dados locais do utilizador
      setState(() {
        _userData?['senha'] = novaSenha;
      });
    } else {
      _mostrarAviso('Erro ao alterar a senha. Tente novamente.', Colors.red.shade400);
    }
  }

  void _mostrarAviso(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      body: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'imagens/logo.png',
                  height: 40,
                ),
                const SizedBox(height: 16),
                Container(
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
                const SizedBox(height: 40),
                Text(
                  'Perfil',
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                // Campos de Nome e Matrícula (não editáveis)
                TextField(
                  controller: _nomeController,
                  enabled: false,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _matriculaController,
                  enabled: false,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.school_outlined),
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: Colors.white24, thickness: 1),
                const SizedBox(height: 20),
                // Campos para alteração de senha
                TextField(
                  controller: _senhaAtualController,
                  obscureText: _obscureSenhaAtual,
                  decoration: InputDecoration(
                    hintText: 'Senha Atual',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscureSenhaAtual
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () {
                        setState(() => _obscureSenhaAtual = !_obscureSenhaAtual);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _novaSenhaController,
                  obscureText: _obscureNovaSenha,
                  decoration: InputDecoration(
                    hintText: 'Nova Senha',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscureNovaSenha
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () {
                        setState(() => _obscureNovaSenha = !_obscureNovaSenha);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _mudarSenha,
                    child: const Text('Mudar senha'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

