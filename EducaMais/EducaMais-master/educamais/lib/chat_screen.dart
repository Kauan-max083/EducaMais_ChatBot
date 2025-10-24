import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'gradient_background.dart';
import 'services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<_Msg> _messages = <_Msg>[
    _Msg(role: 'assistant', text: 'Olá! Sou seu assistente de estudos no EducaHub. Como posso te ajudar a aprender de forma mais eficaz hoje?')
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_Msg(role: 'user', text: text));
    });
    _controller.clear();
    Future.delayed(const Duration(milliseconds: 100), () {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent + 100,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });

    // Chama o N8n e adiciona a resposta do assistente
    ChatService.sendUserText(text).then((reply) {
      if (!mounted) return;
      setState(() {
        _messages.add(_Msg(role: 'assistant', text: reply));
      });
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scroll.hasClients) {
          _scroll.animateTo(
            _scroll.position.maxScrollExtent + 100,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
          );
        }
      });
    }).catchError((e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao contactar o assistente: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      body: SafeArea(
        child: Column(
          children: [
            _TopBar(),
            const SizedBox(height: 8),
            Expanded(
              child: Stack(
                children: [
                  const _ParticlesOverlay(),
                  ListView.builder(
                    controller: _scroll,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final isUser = msg.role == 'user';
                      return Align(
                        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                        child: _Bubble(
                          text: msg.text,
                          isUser: isUser,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const _DividerGlow(bottom: true),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: _InputField(controller: _controller),
                  ),
                  const SizedBox(width: 12),
                  _SendButton(onPressed: _send),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final pink = Theme.of(context).primaryColor;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'E', style: GoogleFonts.poppins(fontWeight: FontWeight.w800, color: Colors.white, fontSize: 28)),
                TextSpan(text: 'Hub', style: GoogleFonts.poppins(fontWeight: FontWeight.w800, color: pink, fontSize: 28)),
              ],
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.menu, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}

class _DividerGlow extends StatelessWidget {
  final bool bottom;
  const _DividerGlow({this.bottom = false});

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final width = screenW * 0.75; // ~75% da largura da tela (mobile-like)
    return Padding(
      padding: EdgeInsets.fromLTRB(16, bottom ? 8 : 10, 16, bottom ? 6 : 10),
      child: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: width,
          height: 1,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.transparent,
                  Colors.white24,
                  Colors.white24,
                  Colors.transparent,
                ],
                stops: [0.0, 0.4, 0.6, 1.0],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ParticlesOverlay extends StatelessWidget {
  const _ParticlesOverlay();

  @override
  Widget build(BuildContext context) {
    final pink = Theme.of(context).primaryColor.withOpacity(0.8);
    return IgnorePointer(
      child: CustomPaint(
        painter: _ParticlesPainter(color: pink),
        size: Size.infinite,
      ),
    );
  }
}

class _ParticlesPainter extends CustomPainter {
  final Color color;
  _ParticlesPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const dots = <Offset>[
      Offset(40, 140),
      Offset(120, 260),
      Offset(220, 420),
      Offset(300, 180),
      Offset(80, 520),
      Offset(200, 80),
      Offset(20, 360),
      Offset(260, 620),
      Offset(140, 700),
      Offset(320, 760),
    ];
    for (final d in dots) {
      canvas.drawCircle(d, 2.0, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Bubble extends StatelessWidget {
  final String text;
  final bool isUser;
  const _Bubble({required this.text, required this.isUser});

  @override
  Widget build(BuildContext context) {
    final bg = isUser ? Theme.of(context).primaryColor : Colors.white.withOpacity(0.06);
    final fg = isUser ? Colors.white : Colors.white;
    final align = isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: align,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(16),
                border: isUser ? null : Border.all(color: Colors.white24, width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Text(
                  text,
                  style: GoogleFonts.poppins(color: fg, fontSize: 14, height: 1.4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  const _InputField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: GoogleFonts.poppins(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Pergunte algo ao EducaHub...',
        hintStyle: GoogleFonts.poppins(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.06),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
      ),
      onSubmitted: (_) => FocusScope.of(context).unfocus(),
    );
  }
}

class _SendButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _SendButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: Material(
        color: Theme.of(context).primaryColor,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const Icon(
            Symbols.send,
            color: Colors.white,
            weight: 600.0, // similar ao restante do app
          ),
        ),
      ),
    );
  }
}

class _Msg {
  final String role;
  final String text;
  const _Msg({required this.role, required this.text});
}
