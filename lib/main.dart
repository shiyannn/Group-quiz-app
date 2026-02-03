import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Cat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF6F4E37),
        scaffoldBackgroundColor: const Color(0xFFF5F1ED),
      ),
      home: const QuizScreen(),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String view = 'start';
  int score = 0;
  bool answered = false;
  int? selectedAnswer;

  int currentQuestionIndex = 0;

    final List<Map<String, dynamic>> questions = [
    {
      'question':
          'A local coffee shop often has long lines during morning rush hours. Which mobile app feature could best help improve customer experience?',
      'answers': [
        'Offer free drinks only on weekends',
        'Increase the price of all drinks',
        'Mobile order ahead and pick-up system',
        'Post more photos on social media',
      ],
      'correctAnswer': 2,
    },
    {
      'question':
          "What is the most common hidden drain on a cafe's daily profit?",
      'answers': [
        'Napkin usage',
        'Milk waste and espresso calibration',
        'Water filtration costs',
        'Wi-Fi fees',
      ],
      'correctAnswer': 1,
    },
    {
      'question':
          "Which of the following is the most effective way to increase customer loyalty for a cafe?",
      'answers': [
        'Offer a loyalty rewards program',
        'Increase prices on popular items',
        'Reduce operating hours',
        'Limit menu options',
      ],
      'correctAnswer': 0,
    },
    {
      'question':
          "What is the most effective way for a cafe to reduce food waste?",
      'answers': [
        'Offer smaller portion sizes',
        'Increase menu prices',
        'Limit operating hours',
        'Reduce staff hours',
      ],
      'correctAnswer': 0,
    },
    {
      'question':
          "Which of the following is the best strategy for a cafe to attract more customers during slow hours?",
      'answers': [
        'Offer discounts and promotions',
        'Increase prices on all items',
        'Reduce menu options',
        'Limit operating hours',
      ],
      'correctAnswer': 0,
    },
  ];
  
  void startQuiz() {
    setState(() {
      view = 'quiz';
      score = 0;
      answered = false;
      selectedAnswer = null;
    });
  }

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;
      if (index == questions[currentQuestionIndex]['correctAnswer']) {

        score++; 
    }
  }
);
  }

  void nextQuestion() {
  setState(() {
    if (currentQuestionIndex < questions.length - 1) {
      currentQuestionIndex++;
      answered = false;
      selectedAnswer = null;
    } else {
      view = 'end';
    }
  });
}

 void restartQuiz() {
  setState(() {
    view = 'start';
    score = 0;
    answered = false;
    selectedAnswer = null;
    currentQuestionIndex = 0;
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1ED),
      body: SafeArea(
        child: Center(
          child: view == 'start'
              ? buildStartView()
              : view == 'quiz'
                  ? buildQuizView()
                  : buildEndView(),
        ),
      ),
    );
  }

//UI design
  Widget buildStartView() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
                  ClipOval(
            child: Image.asset(
              'assets/imgs/cafe.png',
              width: 210,
              height:  210,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Cat-Puccino Cafe',
            style: TextStyle(
              fontSize: 40,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,  
              color: Color(0xFF6F4E37),
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: startQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6F4E37),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Start Quiz',
                style: TextStyle(
                  fontSize: 18,
                  color: Color.fromARGB(255, 224, 208, 208),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildQuizView() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              questions[currentQuestionIndex]['question'],
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFF6F4E37),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          ...List.generate(
            4,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: buildAnswerButton(index),
            ),
          ),
          if (answered) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B6F47),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget buildAnswerButton(int index) {
    bool isSelected = selectedAnswer == index;
    bool isCorrect = index == questions[currentQuestionIndex]['correctAnswer'];


    Color getButtonColor() {
      if (!answered) {
        return Colors.white;
      }
      if (isCorrect) {
        return const Color(0xFFD4E7D4);
      }
      if (isSelected && !isCorrect) {
        return const Color(0xFFE7D4D4);
      }
      return Colors.white;
    }

    Color getBorderColor() {
      if (!answered) {
        return const Color(0xFFD4C4B0);
      }
      if (isCorrect) {
        return const Color(0xFF4A7C59);
      }
      if (isSelected && !isCorrect) {
        return const Color(0xFFC14A4A);
      }
      return const Color(0xFFD4C4B0);
    }

    return InkWell(
      onTap: answered ? null : () => selectAnswer(index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: getButtonColor(),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: getBorderColor(),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: getBorderColor(),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  String.fromCharCode(65 + index),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                questions[currentQuestionIndex]['answers'][index],
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6F4E37),
                ),
              ),
            ),
            if (answered && isCorrect)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF4A7C59),
              ),
            if (answered && isSelected && !isCorrect)
              const Icon(
                Icons.cancel,
                color: Color(0xFFC14A4A),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildEndView() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.emoji_events,
            size: 80,
            color: Color(0xFF6F4E37),
          ),
          const SizedBox(height: 24),
          const Text(
            'Quiz Complete!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6F4E37),
            ),
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'Your Score',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6F4E37),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '$score / ${questions.length}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6F4E37),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: restartQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6F4E37),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Restart',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}