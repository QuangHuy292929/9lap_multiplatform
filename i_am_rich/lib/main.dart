import 'package:flutter/material.dart';

void main() => runApp(const IAmRich());

class IAmRich extends StatelessWidget {
  const IAmRich({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I Am Rich',
      home: Scaffold(
        backgroundColor: const Color(0xFFFEF7FF),
        appBar: AppBar(
          title: const Text('I Am Rich'),
          centerTitle: true,
          backgroundColor: const Color(0xFFF08215),
          surfaceTintColor: Colors.transparent,
        ),
        body: Center(child: Image.asset('images/diamond.png', width: 300)),
      ),
    );
  }
}
