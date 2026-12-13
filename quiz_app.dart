import 'package:flutter/material.dart';

void main() {
  runApp(QuizApp());
}

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;

  Question(this.text, this.options, this.answerIndex);
}

final List<Question> questions = [
  Question(
    'Which language is primarily used to develop Flutter apps?',
    ['Java', 'Dart', 'Python', 'C++'],
    1,
  ),
  Question(
    'What is the smallest building block of a Flutter UI?',
    ['Activity', 'Fragment', 'Widget', 'Module'],
    2,
  ),
  Question(
    'Which function is the entry point of a Dart application?',
    ['start()', 'main()', 'run()', 'init()'],
    1,
  ),
  Question(
    'Which widget arranges children vertically?',
    ['Row', 'Stack', 'Column', 'ListTile'],
    2,
  ),
  Question(
    'Which widget is used to display text in Flutter?',
    ['Text', 'Label', 'TextView', 'Paragraph'],
    0,
  ),
  Question(
    'Which widget allows a user to tap and trigger an action?',
    ['Container', 'ElevatedButton', 'Padding', 'Divider'],
    1,
  ),
  Question(
    'Which widget is commonly used for a scrollable list?',
    ['ListView', 'Column', 'Center', 'Card'],
    0,
  ),
  Question(
    'Which keyword creates a variable whose value cannot be reassigned?',
    ['var', 'dynamic', 'final', 'late'],
    2,
  ),
  Question(
    'Which method updates the UI after state changes in a StatefulWidget?',
    ['buildAgain()', 'refresh()', 'setState()', 'updateUI()'],
    2,
  ),
  Question(
    'Which widget provides material design visual structure?',
    ['MaterialApp', 'Text', 'Icon', 'SizedBox'],
    0,
  ),
];

class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Quiz',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Color(0xFF3268D5),
        scaffoldBackgroundColor: Color(0xFFF3F6FB),
      ),
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;
  int? selectedOption;

  bool get isFinished => currentIndex >= questions.length;

  void chooseAnswer(int optionIndex) {
    if (selectedOption != null) return;

    setState(() {
      selectedOption = optionIndex;
      if (optionIndex == questions[currentIndex].answerIndex) {
        score++;
      }
    });
  }

  void goToNextQuestion() {
    if (selectedOption == null) return;

    setState(() {
      currentIndex++;
      selectedOption = null;
    });
  }

  void restartQuiz() {
    setState(() {
      currentIndex = 0;
      score = 0;
      selectedOption = null;
    });
  }

  Color optionColor(int optionIndex, int correctIndex) {
    if (selectedOption == null) return Colors.white;
    if (optionIndex == correctIndex) return Color(0xFFD9F5E3);
    if (optionIndex == selectedOption) return Color(0xFFFFE0E0);
    return Colors.white;
  }

  Color optionBorderColor(int optionIndex, int correctIndex) {
    if (selectedOption == null) return Color(0xFFE0E6EF);
    if (optionIndex == correctIndex) return Colors.green;
    if (optionIndex == selectedOption) return Colors.red;
    return Color(0xFFE0E6EF);
  }

  @override
  Widget build(BuildContext context) {
    if (isFinished) {
      return buildResultScreen();
    }

    final question = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Flutter Quiz',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF142B4A),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'QUESTION ${currentIndex + 1} OF ${questions.length}',
                        style: TextStyle(
                          color: Color(0xFF718096),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                      Text(
                        'Score: $score',
                        style: TextStyle(
                          color: Color(0xFF3268D5),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: (currentIndex + 1) / questions.length,
                    minHeight: 8,
                    backgroundColor: Color(0xFFE0E6EF),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF3268D5),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  SizedBox(height: 28),
                  Text(
                    'Choose the correct answer',
                    style: TextStyle(
                      color: Color(0xFF718096),
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    question.text,
                    style: TextStyle(
                      color: Color(0xFF142B4A),
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 24),
                  for (int i = 0; i < question.options.length; i++)
                    Padding(
                      padding: EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => chooseAnswer(i),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 17,
                          ),
                          decoration: BoxDecoration(
                            color: optionColor(i, question.answerIndex),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: optionBorderColor(i, question.answerIndex),
                              width: 1.4,
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: Color(0xFFEAF0FF),
                                child: Text(
                                  String.fromCharCode(65 + i),
                                  style: TextStyle(
                                    color: Color(0xFF3268D5),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  question.options[i],
                                  style: TextStyle(
                                    color: Color(0xFF24364B),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (selectedOption != null &&
                                  i == question.answerIndex)
                                Icon(Icons.check_circle, color: Colors.green),
                              if (selectedOption == i &&
                                  i != question.answerIndex)
                                Icon(Icons.cancel, color: Colors.red),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (selectedOption != null) ...[
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: selectedOption == question.answerIndex
                            ? Color(0xFFD9F5E3)
                            : Color(0xFFFFE0E0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        selectedOption == question.answerIndex
                            ? 'Correct! Well done.'
                            : 'Not quite. The correct answer is ${question.options[question.answerIndex]}.',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF24364B),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: goToNextQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF3268D5),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        currentIndex == questions.length - 1
                            ? 'See Results'
                            : 'Next Question',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildResultScreen() {
    final percentage = (score / questions.length) * 100;
    String message;

    if (score >= 8) {
      message = 'Excellent work! You know your Flutter basics.';
    } else if (score >= 5) {
      message = 'Good effort! Keep practising.';
    } else {
      message = 'Keep learning. You can try again!';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz Results'),
        centerTitle: true,
        backgroundColor: Color(0xFF142B4A),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 440),
            child: Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 42,
                      backgroundColor: Color(0xFFEAF0FF),
                      child: Icon(
                        Icons.emoji_events,
                        size: 44,
                        color: Color(0xFF3268D5),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Quiz Completed!',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142B4A),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '$score / ${questions.length}',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3268D5),
                      ),
                    ),
                    Text(
                      '${percentage.toStringAsFixed(0)}% correct',
                      style: TextStyle(color: Color(0xFF718096)),
                    ),
                    SizedBox(height: 18),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF24364B),
                      ),
                    ),
                    SizedBox(height: 26),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: restartQuiz,
                        icon: Icon(Icons.refresh),
                        label: Text('Try Again'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3268D5),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
