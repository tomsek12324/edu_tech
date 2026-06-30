import 'package:flutter/material.dart';

class QuizView extends StatefulWidget {
  const QuizView({super.key});

  @override
  State<QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<QuizView> {
  int _score = 0;
  int _currentQuestionIndex = 0;

  // Daftar data soal ujian
  final List<Map<String, Object>> _questions = [
    {
      'question':
          'Apa bahasa pemrograman yang digunakan dalam pengembangan Flutter?',
      'answers': ['Java', 'Dart', 'Kotlin', 'Swift'],
      'correct': 'Dart',
    },
    {
      'question':
          'Widget mana yang digunakan untuk menyusun elemen secara vertikal?',
      'answers': ['Row', 'Stack', 'Column', 'Container'],
      'correct': 'Column',
    },
    {
      'question': 'Apa perintah CLI untuk membersihkan build cache di Flutter?',
      'answers': [
        'flutter clean',
        'flutter run',
        'flutter upgrade',
        'flutter build',
      ],
      'correct': 'flutter clean',
    },
  ];

  void _answerQuestion(String selectedAnswer) {
    String correctAnswer =
        _questions[_currentQuestionIndex]['correct'] as String;

    setState(() {
      if (selectedAnswer == correctAnswer) {
        _score += 10; // Tambah nilai 10 jika benar
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Jawaban Benar! (+10)'),
            backgroundColor: Colors.green,
            duration: Duration(milliseconds: 500),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Salah! Jawaban benar: $correctAnswer'),
            backgroundColor: Colors.red,
            duration: Duration(milliseconds: 800),
          ),
        );
      }

      // Lanjut ke soal berikutnya jika masih ada
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        // Jika soal sudah habis, tampilkan dialog selesai
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            title: const Text('Kuis Selesai!'),
            content: Text('Total Skor Anda: $_score'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _resetQuiz();
                },
                child: const Text('Ulangi Kuis'),
              ),
            ],
          ),
        );
      }
    });
  }

  void _resetQuiz() {
    setState(() {
      _score = 0;
      _currentQuestionIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];
    final answersList = currentQuestion['answers'] as List<String>;

    return Scaffold(
      appBar: AppBar(title: const Text('Kuis Interaktif')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Skor Anda: $_score',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Pertanyaan ${_currentQuestionIndex + 1} dari ${_questions.length}',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    currentQuestion['question'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Me-render opsi jawaban pilihan ganda secara dinamis
              ...answersList.map((answer) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(color: Colors.deepPurple),
                    ),
                    onPressed: () => _answerQuestion(answer),
                    child: Text(answer, style: const TextStyle(fontSize: 16)),
                  ),
                );
              }),
              const SizedBox(height: 20),
              TextButton(
                onPressed: _resetQuiz,
                child: const Text(
                  'Reset Kuis',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
