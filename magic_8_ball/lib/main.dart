import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const MagicBallApp());

class MagicBallApp extends StatelessWidget {
  const MagicBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magic 8 Ball',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const BallPage(),
    );
  }
}

class BallPage extends StatefulWidget {
  const BallPage({super.key});

  @override
  State<BallPage> createState() => _BallPageState();
}

class _BallPageState extends State<BallPage> {
  final _random = Random();
  int _ball = 1;

  void _ask() => setState(() => _ball = _random.nextInt(5) + 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF7FF),
      appBar: AppBar(
        title: const Text('Ask Me Anything'),
        backgroundColor: const Color(0xFFD1BCFF),
      ),
      body: Center(
        child: GestureDetector(
          onTap: _ask,
          child: Padding(
            padding: const EdgeInsets.all(70),
            child: Image.asset('assets/ball$_ball.png', gaplessPlayback: true),
          ),
        ),
      ),
    );
  }
}
