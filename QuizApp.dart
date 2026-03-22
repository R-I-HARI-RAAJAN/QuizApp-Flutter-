import 'package:flutter/material.dart';

void main() {
  runApp(QuizApp());
}

class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: QuizPage());
  }
}

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int questionIndex = 0;
  int score = 0;

  List questions = [
    {
      "question": "Capital of India?",
      "answers": [
        {"text": "Delhi", "correct": true},
        {"text": "Chennai", "correct": false},
        {"text": "Mumbai", "correct": false},
        {"text": "Kolkata", "correct": false},
      ],
    },
    {
      "question": "Flutter is developed by?",
      "answers": [
        {"text": "Google", "correct": true},
        {"text": "Microsoft", "correct": false},
        {"text": "Apple", "correct": false},
        {"text": "Meta", "correct": false},
      ],
    },
    {
      "question": "2 + 2 = ?",
      "answers": [
        {"text": "3", "correct": false},
        {"text": "4", "correct": true},
        {"text": "5", "correct": false},
        {"text": "6", "correct": false},
      ],
    },
  ];

  void answer(bool correct) {
    if (correct) {
      score++;
    }

    setState(() {
      questionIndex++;
    });
  }

  void restart() {
    setState(() {
      questionIndex = 0;
      score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questionIndex < questions.length) {
      return Scaffold(
        appBar: AppBar(title: Text("Quiz App")),
        body: Column(
          children: [
            SizedBox(height: 20),

            Text(
              questions[questionIndex]["question"],
              style: TextStyle(fontSize: 22),
            ),

            SizedBox(height: 20),

            ...(questions[questionIndex]["answers"] as List).map((ans) {
              return Container(
                width: double.infinity,
                margin: EdgeInsets.all(8),
                child: ElevatedButton(
                  onPressed: () => answer(ans["correct"]),
                  child: Text(ans["text"]),
                ),
              );
            }).toList(),
          ],
        ),
      );
    }

    /// Result Screen
    return Scaffold(
      appBar: AppBar(title: Text("Result")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Your Score: $score", style: TextStyle(fontSize: 28)),

            SizedBox(height: 20),

            ElevatedButton(onPressed: restart, child: Text("Restart")),
          ],
        ),
      ),
    );
  }
}
