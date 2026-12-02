import 'package:flutter/material.dart';

void main() => runApp(const MiCard());

const _orange = Color(0xFFFF5F1F);

class MiCard extends StatelessWidget {
  const MiCard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MiCard',
      home: Scaffold(
        backgroundColor: _orange,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('images/avatar.png'),
                ),
                const Text(
                  'ThinkPad E14',
                  style: TextStyle(
                    fontFamily: 'Pacifico',
                    fontSize: 36,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'FLUTTER DEVELOPER',
                  style: TextStyle(
                    fontSize: 17,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                  width: 150,
                  child: Divider(color: Colors.white70),
                ),
                const _InfoCard(icon: Icons.phone, text: '+84 394 281 107'),
                const _InfoCard(
                  icon: Icons.email,
                  text: 'flutter.developer@gmail.com',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      child: ListTile(
        leading: Icon(icon, size: 20, color: _orange),
        title: Text(text, style: const TextStyle(color: _orange, fontSize: 16)),
      ),
    );
  }
}
