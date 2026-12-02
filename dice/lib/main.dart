import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const DiceApp());

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Dice'),
          centerTitle: true,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
        ),
        body: const DicePage(),
      ),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  final _random = Random();
  int _left = 6;
  int _right = 4;

  void _roll() {
    setState(() {
      _left = _random.nextInt(6) + 1;
      _right = _random.nextInt(6) + 1;
    });
  }

  Widget _die(int value) {
    return Expanded(
      child: TextButton(
        onPressed: _roll,
        style: TextButton.styleFrom(padding: const EdgeInsets.all(38)),
        child: Image.asset('assets/dice$value.png'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: Row(children: [_die(_left), _die(_right)]));
  }
}
