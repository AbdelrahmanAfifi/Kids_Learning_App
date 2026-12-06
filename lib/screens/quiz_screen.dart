import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:math';
import 'package:flutter/services.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AudioPlayer player = AudioPlayer();

  // === قاعدة البيانات الكاملة (30 سؤال) ===
  final List<Map<String, dynamic>> _allQuestions = [
    // 1. الحيوانات (Animals) - 10 أسئلة
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/cat.png',
      'options': ['Dog', 'Cat', 'Lion'],
      'answer': 'Cat',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/dog.png',
      'options': ['Cat', 'Dog', 'Elephant'],
      'answer': 'Dog',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/lion.png',
      'options': ['Tiger', 'Lion', 'Cheetah'],
      'answer': 'Lion',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/elephant.png',
      'options': ['Elephant', 'Rhino', 'Hippo'],
      'answer': 'Elephant',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/giraffe.png',
      'options': ['Zebra', 'Giraffe', 'Camel'],
      'answer': 'Giraffe',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/zebra.png',
      'options': ['Giraffe', 'Zebra', 'Horse'],
      'answer': 'Zebra',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/monkey.png',
      'options': ['Gorilla', 'Monkey', 'Orangutan'],
      'answer': 'Monkey',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/tiger.png',
      'options': ['Tiger', 'Lion', 'Leopard'],
      'answer': 'Tiger',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/panda.png',
      'options': ['Bear', 'Panda', 'Koala'],
      'answer': 'Panda',
      'category': 'Animals',
    },
    {
      'question': 'What is this?',
      'image': 'assets/images/animals/kangaroo.png',
      'options': ['Kangaroo', 'Wallaby', 'Koala'],
      'answer': 'Kangaroo',
      'category': 'Animals',
    },

    // 2. الأرقام (Numbers) - 10 أسئلة
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/1.png',
      'options': ['One', 'Two', 'Three'],
      'answer': 'One',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/2.png',
      'options': ['Two', 'Three', 'Four'],
      'answer': 'Two',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/3.png',
      'options': ['Three', 'Four', 'Five'],
      'answer': 'Three',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/4.png',
      'options': ['Four', 'Five', 'Six'],
      'answer': 'Four',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/5.png',
      'options': ['Five', 'Six', 'Seven'],
      'answer': 'Five',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/6.png',
      'options': ['Six', 'Seven', 'Eight'],
      'answer': 'Six',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/7.png',
      'options': ['Seven', 'Eight', 'Nine'],
      'answer': 'Seven',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/8.png',
      'options': ['Eight', 'Nine', 'Ten'],
      'answer': 'Eight',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/9.png',
      'options': ['Nine', 'Ten', 'Eight'],
      'answer': 'Nine',
      'category': 'Numbers',
    },
    {
      'question': 'What number is this?',
      'image': 'assets/images/numbers/10.png',
      'options': ['Ten', 'Nine', 'Eight'],
      'answer': 'Ten',
      'category': 'Numbers',
    },

    // 3. الألوان (Colors) - 10 أسئلة
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/red.png',
      'options': ['Red', 'Blue', 'Green'],
      'answer': 'Red',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/blue.png',
      'options': ['Blue', 'Red', 'Yellow'],
      'answer': 'Blue',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/green.png',
      'options': ['Green', 'Yellow', 'Blue'],
      'answer': 'Green',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/yellow.png',
      'options': ['Yellow', 'Orange', 'Red'],
      'answer': 'Yellow',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/orange.png',
      'options': ['Orange', 'Pink', 'Purple'],
      'answer': 'Orange',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/purple.png',
      'options': ['Purple', 'Pink', 'Brown'],
      'answer': 'Purple',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/pink.png',
      'options': ['Pink', 'Purple', 'Red'],
      'answer': 'Pink',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/brown.png',
      'options': ['Brown', 'Black', 'White'],
      'answer': 'Brown',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/black.png',
      'options': ['Black', 'White', 'Gray'],
      'answer': 'Black',
      'category': 'Colors',
    },
    {
      'question': 'What color is this?',
      'image': 'assets/images/colors/white.png',
      'options': ['White', 'Black', 'Gray'],
      'answer': 'White',
      'category': 'Colors',
    },
  ];

  List<Map<String, dynamic>> _questions = []; // الأسئلة اللي هتظهر (5 أسئلة من الـ 30)
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _isAnswered = false;
  String _feedbackMessage = '';
  String selectedOption = '';

  Future<String> _resolveImagePath(String rawPath) async {
    final normalized = rawPath.replaceAll('\\', '/').trim();
    final fileName = normalized.split('/').last;
    final candidates = <String>[
      normalized,
      'assets/images/$fileName',
    ];

    for (final path in candidates) {
      try {
        await rootBundle.load(path);
        return path;
      } catch (_) {
        // try next candidate
      }
    }
    return normalized;
  }

  @override
  void initState() {
    super.initState();
    _loadRandomQuestions(); // تحميل أسئلة عشوائية عند بدء التطبيق
    _testAudioFiles();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  // دالة لاختيار 5 أسئلة عشوائية من الـ 30
  void _loadRandomQuestions() {
    final random = Random();
    final List<Map<String, dynamic>> shuffledList = List.from(_allQuestions);
    shuffledList.shuffle(random); // خلط كل الأسئلة
    _questions = shuffledList.take(5).toList(); // أخذ أول 5 أسئلة بعد الخلط
  }

  // دالة لإعادة تحميل أسئلة جديدة (عند الضغط على Retry)
  void _reloadRandomQuestions() {
    _loadRandomQuestions();
    _currentQuestionIndex = 0;
    _score = 0;
    _isAnswered = false;
    _feedbackMessage = '';
    selectedOption = '';
  }

  Future<void> _testAudioFiles() async {
    try {
      await player.play(AssetSource('sounds/correct_&_wrong/correct.mp3'));
      await Future.delayed(const Duration(milliseconds: 300));
      await player.stop();
      return;
    } catch (e) {
      print('المسار correct.mp3 فشل: $e');
    }

    try {
      await player.play(AssetSource('sounds/correct_&_wrong/correct.mp3'));
      await Future.delayed(const Duration(milliseconds: 300));
      await player.stop();
      return;
    } catch (e) {
      print('المسار assets/correct.mp3 فشل: $e');
    }
  }

  Future<void> _playSound(String fileName) async {
    try {
      await player.play(AssetSource(fileName));
      return;
    } catch (e) {
      try {
        await player.play(AssetSource('assets/$fileName'));
      } catch (e2) {
        print('فشل تشغيل الصوت: $e2');
      }
    }
  }

  void _checkAnswer(String selectedAnswer) async {
    if (_isAnswered) return;

    setState(() {
      _isAnswered = true;
      selectedOption = selectedAnswer;
    });

    if (selectedAnswer == _questions[_currentQuestionIndex]['answer']) {
      _score++;
      _feedbackMessage = '🎉 Excellent! 🎉';
      await _playSound('sounds/correct_&_wrong/correct.mp3');
    } else {
      _feedbackMessage = '❌ Oops! Try Again ❌';
      await _playSound('sounds/correct_&_wrong/wrong.mp3');
    }
  }

  void _nextQuestion() {
    if (_currentQuestionIndex + 1 < _questions.length) {
      setState(() {
        _currentQuestionIndex++;
        _isAnswered = false;
        _feedbackMessage = '';
        selectedOption = '';
      });
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.emoji_events, color: Colors.amber, size: 30),
            SizedBox(width: 10),
            Text('Your Result', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_score / ${_questions.length}',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            const SizedBox(height: 10),
            Text(
              _score == _questions.length
                  ? '🏆 Perfect Score! 🏆'
                  : 'Keep Learning! 🌟',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            icon: const Icon(Icons.exit_to_app),
            label: const Text('Finish'),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _reloadRandomQuestions(); // إعادة تحميل أسئلة جديدة
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('New Quiz'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // لو لسه الأسئلة محملتش، خد بالك
    if (_questions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Header with Score and Category
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Category Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            currentQ['category'] == 'Animals'
                                ? Icons.pets
                                : (currentQ['category'] == 'Numbers'
                                ? Icons.numbers
                                : Icons.color_lens),
                            color: Colors.amber,
                            size: 18,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            currentQ['category'],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Score Card
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 5),
                          Text(
                            'Score: $_score',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Question Progress
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    'Question ${_currentQuestionIndex + 1}/${_questions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Question Card
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        currentQ['question'],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF333333),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      FutureBuilder<String>(
                        future: _resolveImagePath(currentQ['image'] as String),
                        builder: (context, snapshot) {
                          final imagePath = snapshot.data ?? (currentQ['image'] as String);
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              imagePath,
                              height: 150,
                              width: 150,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                debugPrint('Failed to load image asset: $imagePath');
                                return Container(
                                  height: 150,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Center(
                                    child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Options
                Expanded(
                  child: ListView(
                    children: currentQ['options'].map<Widget>((option) {
                      bool isCorrect = option == currentQ['answer'];
                      bool isSelected = _isAnswered && option == selectedOption;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          child: Material(
                            elevation: _isAnswered ? 0 : 5,
                            borderRadius: BorderRadius.circular(20),
                            child: InkWell(
                              onTap: _isAnswered ? null : () {
                                _checkAnswer(option);
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                                decoration: BoxDecoration(
                                  color: _isAnswered
                                      ? (isCorrect
                                      ? Colors.green.shade100
                                      : (isSelected
                                      ? Colors.red.shade100
                                      : Colors.white))
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: _isAnswered
                                        ? (isCorrect
                                        ? Colors.green
                                        : (isSelected
                                        ? Colors.red
                                        : Colors.grey.shade300))
                                        : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      _isAnswered && isCorrect
                                          ? Icons.check_circle
                                          : (_isAnswered && isSelected
                                          ? Icons.cancel
                                          : Icons.circle_outlined),
                                      color: _isAnswered
                                          ? (isCorrect
                                          ? Colors.green
                                          : (isSelected
                                          ? Colors.red
                                          : Colors.grey))
                                          : Colors.purple,
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Text(
                                        option,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: _isAnswered
                                              ? (isCorrect
                                              ? Colors.green.shade900
                                              : (isSelected
                                              ? Colors.red.shade900
                                              : Colors.black87))
                                              : Colors.black87,
                                        ),
                                      ),
                                    ),
                                    if (_isAnswered && isCorrect)
                                      const Icon(Icons.emoji_emotions, color: Colors.green),
                                    if (_isAnswered && isSelected && !isCorrect)
                                      const Icon(Icons.sentiment_dissatisfied, color: Colors.red),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                // Feedback Message
                if (_feedbackMessage.isNotEmpty)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: _feedbackMessage.contains('Excellent')
                          ? Colors.green.shade100
                          : Colors.red.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _feedbackMessage.contains('Excellent') ? Icons.celebration : Icons.sentiment_dissatisfied,
                          color: _feedbackMessage.contains('Excellent') ? Colors.green : Colors.red,
                          size: 30,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          _feedbackMessage,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _feedbackMessage.contains('Excellent') ? Colors.green.shade900 : Colors.red.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 10),

                // Next Button
                if (_isAnswered)
                  AnimatedOpacity(
                    opacity: _isAnswered ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: ElevatedButton(
                      onPressed: _nextQuestion,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.purple,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('Next Question', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
