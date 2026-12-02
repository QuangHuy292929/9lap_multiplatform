import 'package:flutter/material.dart';

import 'question.dart';

void main() => runApp(const Quizzler());

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  static const _questions = <Question>[
    Question('Việt Nam có đường biên giới với Campuchia.', true),
    Question('Thủ đô của Úc là Sydney.', false),
    Question('Mặt trời mọc ở hướng Tây.', false),
    Question('Nước sôi ở 100 độ C ở điều kiện áp suất tiêu chuẩn.', true),
    Question('Sông Mê Kông chảy qua Việt Nam.', true),
    Question('Con người có 3 lá phổi.', false),
    Question('Trái Đất là hành tinh thứ ba tính từ Mặt Trời.', true),
  ];

  final List<Icon> _scoreKeeper = [];
  int _index = 0;

  void _checkAnswer(bool userAnswer) {
    final correct = _questions[_index].answer == userAnswer;
    setState(() {
      _scoreKeeper.add(
        correct
            ? const Icon(Icons.check, color: Colors.green)
            : const Icon(Icons.close, color: Colors.red),
      );
      if (_index < _questions.length - 1) {
        _index++;
      } else {
        // Hết câu hỏi: khởi động lại từ đầu và xoá điểm cũ.
        _index = 0;
        _scoreKeeper.clear();
      }
    });
  }

  Widget _answerButton(String label, Color color, bool value) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: color,
            shape: const StadiumBorder(),
          ),
          onPressed: () => _checkAnswer(value),
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                _questions[_index].text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25, color: Colors.white),
              ),
            ),
          ),
        ),
        _answerButton('Đúng', const Color(0xFF4CAF50), true),
        _answerButton('Sai', const Color(0xFFF44336), false),
        SizedBox(height: 24, child: Row(children: [for (final i in _scoreKeeper) i])),
      ],
    );
  }
}
