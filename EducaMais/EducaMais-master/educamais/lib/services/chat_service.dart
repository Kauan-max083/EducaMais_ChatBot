/*
  Arquivo: services/chat_service.dart
  Objetivo: Conectar o app ao "robô" (N8n) via internet.
  Como funciona (em termos simples):
  - Pega um endereço secreto (URL) guardado no arquivo .env.
  - Quando o usuário envia uma mensagem, mandamos esse texto para essa URL.
  - Esperamos a resposta do robô (N8n) e devolvemos o texto de resposta para a tela do chat.
 */
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ChatService {
  // URL secreta do serviço N8n, lida do arquivo .env 
  static final String _webhookUrl = (dotenv.env['N8N_WEBHOOK_URL'] ?? '').trim();

  // Função ASSÍNCRONA que envia o texto do usuário para o N8n e retorna a resposta como texto (String)
  static Future<String> sendUserText(String userText) async {
    if (_webhookUrl.isEmpty) {
      throw Exception('N8N_WEBHOOK_URL não configurada (.env)');
    }

    final uri = Uri.parse(_webhookUrl);

    final response = await http
        .post(
          uri,
          headers: const {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            
            'text': userText,
          }),
        )
        .timeout(const Duration(seconds: 40));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);
      // compatível com o exemplo recebido (response.data.text)
      final reply = data['text'] ?? data['reply'] ?? data['message'] ?? '';
      if (reply is String && reply.isNotEmpty) return reply;
      throw Exception('Resposta do N8n inválida');
    } else {
      throw Exception('Erro ${response.statusCode} ao chamar o N8n');
    }
  }
}
