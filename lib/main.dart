import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const FinoraApp());
}

// FINORA COLOUR PALETTE — Palette B
const Color lavender = Color(0xFFF7F3FF);
const Color purple = Color(0xFF6546C8);
const Color lightPurple = Color(0xFFB69AF5);
const Color gold = Color(0xFFFFD477);
const Color darkText = Color(0xFF29213D);
const Color palePurple = Color(0xFFEDE6FF);

// QUESTION MODEL
class QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}

// QUESTION BANK
final Map<String, List<QuizQuestion>> quizData = {
  'Budgeting': [
    QuizQuestion(
      question: 'What is a budget?',
      options: [
        'A shopping list',
        'A plan for income and expenses',
        'A type of loan',
        'A bank account',
      ],
      answer: 1,
      explanation: 'A budget helps you plan how to spend and save your money.',
    ),
    QuizQuestion(
      question: 'What does income mean?',
      options: ['Money earned', 'Money borrowed', 'Money spent', 'Money lost'],
      answer: 0,
      explanation: 'Income is the money you receive, such as salary or allowance.',
    ),
    QuizQuestion(
      question: 'Which is a fixed expense?',
      options: ['Movie tickets', 'Shopping', 'Monthly rent', 'Eating out'],
      answer: 2,
      explanation: 'Rent is generally a fixed recurring expense.',
    ),
  ],
  'Saving': [
    QuizQuestion(
      question: 'Why should you save money?',
      options: [
        'To avoid planning',
        'To prepare for future needs',
        'To spend everything later',
        'To increase expenses',
      ],
      answer: 1,
      explanation: 'Savings help you prepare for emergencies and future goals.',
    ),
    QuizQuestion(
      question: 'What is an emergency fund?',
      options: [
        'Money for shopping',
        'Money for vacations',
        'Money kept for unexpected expenses',
        'Money spent every day',
      ],
      answer: 2,
      explanation: 'An emergency fund provides support during unexpected situations.',
    ),
    QuizQuestion(
      question: 'Which habit helps build savings?',
      options: [
        'Saving regularly',
        'Ignoring expenses',
        'Borrowing frequently',
        'Spending impulsively',
      ],
      answer: 0,
      explanation: 'Consistent saving helps you build money over time.',
    ),
  ],
  'Banking & Interest': [
    QuizQuestion(
      question: 'What is interest?',
      options: [
        'A bank fee only',
        'The cost of borrowing or reward for saving money',
        'A type of tax',
        'A shopping discount',
      ],
      answer: 1,
      explanation: 'Interest is paid on savings or charged on borrowed money.',
    ),
    QuizQuestion(
      question: 'What is a savings account?',
      options: [
        'An account used to store money',
        'A loan agreement',
        'A stock exchange',
        'A credit card',
      ],
      answer: 0,
      explanation: 'A savings account lets you deposit and withdraw money while earning interest.',
    ),
    QuizQuestion(
      question: 'What does ATM stand for?',
      options: [
        'Automatic Transfer Method',
        'Any Time Money',
        'Automated Teller Machine',
        'Account Transfer Mode',
      ],
      answer: 2,
      explanation: 'ATM stands for Automated Teller Machine.',
    ),
  ],
  'Digital Safety': [
    QuizQuestion(
      question: 'Should you share your UPI PIN?',
      options: [
        'With friends',
        'With callers claiming to be bank staff',
        'Never share it',
        'On social media',
      ],
      answer: 2,
      explanation: 'Never share your UPI PIN, OTP or banking passwords.',
    ),
    QuizQuestion(
      question: 'What should you do with a suspicious payment link?',
      options: [
        'Click immediately',
        'Forward it',
        'Enter your bank details',
        'Avoid clicking and verify the source',
      ],
      answer: 3,
      explanation: 'Suspicious links may be phishing attempts designed to steal information.',
    ),
    QuizQuestion(
      question: 'When do you enter your UPI PIN?',
      options: [
        'To receive every payment',
        'To authorise a payment',
        'To check a message',
        'To receive an OTP',
      ],
      answer: 1,
      explanation: 'A UPI PIN is used to authorise payments, not to receive money.',
    ),
  ],
  'Loans': [
    QuizQuestion(
      question: 'What is a loan?',
      options: [
        'Money borrowed that must be repaid',
        'Free money',
        'A savings account',
        'A salary',
      ],
      answer: 0,
      explanation: 'A loan is borrowed money that must be repaid, usually with interest.',
    ),
    QuizQuestion(
      question: 'What is the principal amount?',
      options: [
        'The interest paid',
        'The original amount borrowed',
        'A late fee',
        'The monthly income',
      ],
      answer: 1,
      explanation: 'Principal is the original amount borrowed before interest.',
    ),
    QuizQuestion(
      question: 'What happens if you miss loan payments?',
      options: [
        'Your loan disappears',
        'Your interest becomes zero',
        'You may face penalties and credit-score damage',
        'You receive a reward',
      ],
      answer: 2,
      explanation: 'Missing repayments can result in penalties and affect your credit history.',
    ),
  ],
  'Investments': [
    QuizQuestion(
      question: 'What is a stock?',
      options: [
        'A type of bank loan',
        'A grocery product',
        'A monthly bill',
        'A share of ownership in a company',
      ],
      answer: 3,
      explanation: 'Buying a stock means owning a small share of a company.',
    ),
    QuizQuestion(
      question: 'What is diversification?',
      options: [
        'Investing all money in one stock',
        'Spreading investments across different assets',
        'Avoiding all investments',
        'Borrowing to invest',
      ],
      answer: 1,
      explanation: 'Diversification spreads risk across different investments.',
    ),
    QuizQuestion(
      question: 'Which statement about investments is correct?',
      options: [
        'All investments guarantee profit',
        'Stocks never lose value',
        'Investments involve risk',
        'Returns are always fixed',
      ],
      answer: 2,
      explanation: 'Investment values can rise or fall, so returns are not guaranteed.',
    ),
  ],
};


// LOCAL PROGRESS STORAGE
class FinoraProgress {
  int xp;
  int streak;
  int quizzes;
  int correct;
  int answered;
  String lastActiveDate;

  FinoraProgress({
    this.xp = 0,
    this.streak = 0,
    this.quizzes = 0,
    this.correct = 0,
    this.answered = 0,
    this.lastActiveDate = '',
  });

  int get level => (xp ~/ 100) + 1;
  int get xpInLevel => xp % 100;
  double get accuracy => answered == 0 ? 0 : correct / answered;

  static Future<FinoraProgress> load() async {
    final prefs = await SharedPreferences.getInstance();
    return FinoraProgress(
      xp: prefs.getInt('finora_xp') ?? 0,
      streak: prefs.getInt('finora_streak') ?? 0,
      quizzes: prefs.getInt('finora_quizzes') ?? 0,
      correct: prefs.getInt('finora_correct') ?? 0,
      answered: prefs.getInt('finora_answered') ?? 0,
      lastActiveDate: prefs.getString('finora_last_active') ?? '',
    );
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('finora_xp', xp);
    await prefs.setInt('finora_streak', streak);
    await prefs.setInt('finora_quizzes', quizzes);
    await prefs.setInt('finora_correct', correct);
    await prefs.setInt('finora_answered', answered);
    await prefs.setString('finora_last_active', lastActiveDate);
  }

  void recordQuiz(int earnedXP, int score, int total) {
    xp += earnedXP;
    quizzes++;
    correct += score;
    answered += total;

    final now = DateTime.now();
    final today = '${now.year}-${now.month}-${now.day}';
    final yesterdayDate = now.subtract(const Duration(days: 1));
    final yesterday =
        '${yesterdayDate.year}-${yesterdayDate.month}-${yesterdayDate.day}';

    if (lastActiveDate == today) {
      // A second quiz on the same day does not increase the streak.
    } else if (lastActiveDate == yesterday) {
      streak++;
    } else {
      streak = 1;
    }
    lastActiveDate = today;
  }

  List<String> get unlockedBadges {
    final badges = <String>[];
    if (quizzes >= 1) badges.add('First Quiz');
    if (xp >= 100) badges.add('XP Explorer');
    if (quizzes >= 5) badges.add('Quiz Enthusiast');
    if (streak >= 3) badges.add('3-Day Streak');
    if (streak >= 7) badges.add('Week Warrior');
    if (accuracy >= 0.8 && answered >= 5) badges.add('Sharp Thinker');
    return badges;
  }
}

class FinoraApp extends StatelessWidget {
  const FinoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FINORA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: lavender,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        appBarTheme: const AppBarTheme(
          backgroundColor: lavender,
          foregroundColor: darkText,
          elevation: 0,
        ),
      ),
      home: const QuizHomeScreen(),
    );
  }
}

// HOME / CATEGORY SCREEN
class QuizHomeScreen extends StatefulWidget {
  const QuizHomeScreen({super.key});

  @override
  State<QuizHomeScreen> createState() => _QuizHomeScreenState();
}

class _QuizHomeScreenState extends State<QuizHomeScreen> {
  String selectedCategory = 'Budgeting';
  FinoraProgress progress = FinoraProgress();
  bool isLoadingProgress = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final saved = await FinoraProgress.load();
    if (!mounted) return;
    setState(() {
      progress = saved;
      isLoadingProgress = false;
    });
  }

  Future<void> _recordQuiz(int xp, int score, int total) async {
    setState(() {
      progress.recordQuiz(xp, score, total);
    });
    await progress.save();
  }

  void _openProgress() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProgressScreen(progress: progress),
      ),
    );
  }

  final List<Map<String, dynamic>> categories = [
    {'name': 'Budgeting', 'icon': Icons.account_balance_wallet_rounded},
    {'name': 'Saving', 'icon': Icons.savings_rounded},
    {'name': 'Banking & Interest', 'icon': Icons.account_balance_rounded},
    {'name': 'Digital Safety', 'icon': Icons.security_rounded},
    {'name': 'Loans', 'icon': Icons.payments_rounded},
    {'name': 'Investments', 'icon': Icons.trending_up_rounded},
  ];

  void startQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          category: selectedCategory,
          onQuizCompleted: (xp, score, total) {
            _recordQuiz(xp, score, total);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'FINORA',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: purple,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'Learn. Practice. Grow.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE8DEFF),
                    child: Icon(Icons.person_rounded, color: purple),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Hey there! 👋',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ready to level up your money skills?',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _statCard(Icons.bolt_rounded, 'YOUR XP', '${progress.xp} XP'),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _statCard(
                      Icons.local_fire_department_rounded,
                      'DAILY STREAK',
                      '${progress.streak} Days',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'LEVEL ${progress.level}',
                    style: const TextStyle(
                      color: purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${progress.xpInLevel}/100 XP to next level',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress.xpInLevel / 100,
                  minHeight: 8,
                  backgroundColor: const Color(0xFFE7DFFC),
                  color: lightPurple,
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _openProgress,
                  icon: const Icon(Icons.insights_rounded),
                  label: const Text('View My Progress'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: purple,
                    side: const BorderSide(color: lightPurple),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Your learning journey',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: const LinearProgressIndicator(
                  value: 0.4,
                  minHeight: 10,
                  backgroundColor: Color(0xFFE7DFFC),
                  color: purple,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Choose your topic',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pick a topic and test your knowledge!',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 18),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.4,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = selectedCategory == category['name'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category['name'] as String;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: isSelected ? purple : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? purple : const Color(0xFFE9E2F8),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            category['icon'] as IconData,
                            color: isSelected ? Colors.white : purple,
                            size: 28,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            category['name'] as String,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: isSelected ? Colors.white : darkText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: startQuiz,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: const Text(
                    'Start Quiz →',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: purple, size: 26),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: darkText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// QUIZ / MCQ SCREEN
class QuizScreen extends StatefulWidget {
  final String category;
  final void Function(int xp, int score, int total) onQuizCompleted;

  const QuizScreen({
    super.key,
    required this.category,
    required this.onQuizCompleted,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int? selectedAnswer;
  int score = 0;
  bool answered = false;

  late final List<QuizQuestion> questions;

  @override
  void initState() {
    super.initState();
    questions = quizData[widget.category] ?? quizData['Budgeting']!;
  }

  void checkAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;
      if (index == questions[currentQuestion].answer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
        answered = false;
      });
      return;
    }

    final earnedXP = (score * 10) + 20;
    widget.onQuizCompleted(earnedXP, score, questions.length);
    final navigator = Navigator.of(context);

    navigator.pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          category: widget.category,
          score: score,
          total: questions.length,
          earnedXP: earnedXP,
          onRetry: () {
            navigator.pushReplacement(
              MaterialPageRoute(
                builder: (_) => QuizScreen(
                  category: widget.category,
                  onQuizCompleted: widget.onQuizCompleted,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: purple),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'QUESTION ${currentQuestion + 1} OF ${questions.length}',
                    style: const TextStyle(
                      color: purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$score correct',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: (currentQuestion + 1) / questions.length,
                  minHeight: 9,
                  backgroundColor: const Color(0xFFE7DFFC),
                  color: purple,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'TEST YOUR KNOWLEDGE',
                style: TextStyle(
                  color: lightPurple,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: const TextStyle(
                  fontSize: 23,
                  height: 1.4,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 28),
              ...List.generate(question.options.length, (index) {
                final isCorrect = index == question.answer;
                final isSelected = selectedAnswer == index;

                Color background = Colors.white;
                Color border = const Color(0xFFE9E2F8);

                if (answered && isCorrect) {
                  background = const Color(0xFFE0F5E8);
                  border = Colors.green;
                } else if (answered && isSelected) {
                  background = const Color(0xFFFFE6E6);
                  border = Colors.red;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 13),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => checkAnswer(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: background,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: border, width: 1.5),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              question.options[index],
                              style: const TextStyle(
                                color: darkText,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (answered && isCorrect)
                            const Icon(Icons.check_circle, color: Colors.green),
                          if (answered && isSelected && !isCorrect)
                            const Icon(Icons.cancel, color: Colors.red),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              if (answered) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: palePurple,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '${selectedAnswer == question.answer ? 'Correct! 🎉' : 'Not quite!'}\n${question.explanation}',
                    style: const TextStyle(color: darkText, height: 1.5),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: answered ? nextQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: lightPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    currentQuestion == questions.length - 1
                        ? 'See Results'
                        : 'Next Question →',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}


// PROGRESS DASHBOARD
class ProgressScreen extends StatelessWidget {
  final FinoraProgress progress;

  const ProgressScreen({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final badges = <Map<String, dynamic>>[
      {'name': 'First Quiz', 'detail': 'Complete your first quiz', 'icon': Icons.flag_rounded, 'unlocked': progress.quizzes >= 1},
      {'name': 'XP Explorer', 'detail': 'Earn 100 XP', 'icon': Icons.bolt_rounded, 'unlocked': progress.xp >= 100},
      {'name': 'Quiz Enthusiast', 'detail': 'Complete 5 quizzes', 'icon': Icons.auto_awesome_rounded, 'unlocked': progress.quizzes >= 5},
      {'name': '3-Day Streak', 'detail': 'Learn 3 days in a row', 'icon': Icons.local_fire_department_rounded, 'unlocked': progress.streak >= 3},
      {'name': 'Week Warrior', 'detail': 'Reach a 7-day streak', 'icon': Icons.military_tech_rounded, 'unlocked': progress.streak >= 7},
      {'name': 'Sharp Thinker', 'detail': 'Reach 80% accuracy (5+ questions)', 'icon': Icons.psychology_rounded, 'unlocked': progress.accuracy >= 0.8 && progress.answered >= 5},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [purple, Color(0xFF8B70DF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('YOUR FINORA JOURNEY', style: TextStyle(color: Colors.white70, letterSpacing: 1, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text('Level ${progress.level}', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('${progress.xp} total XP', style: const TextStyle(color: Colors.white, fontSize: 16)),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: LinearProgressIndicator(
                      value: progress.xpInLevel / 100,
                      minHeight: 9,
                      backgroundColor: Colors.white30,
                      color: gold,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text('${progress.xpInLevel}/100 XP to the next level', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(child: _metric('🔥', '${progress.streak}', 'Day streak')),
                const SizedBox(width: 12),
                Expanded(child: _metric('📝', '${progress.quizzes}', 'Quizzes')),
                const SizedBox(width: 12),
                Expanded(child: _metric('🎯', '${(progress.accuracy * 100).round()}%', 'Accuracy')),
              ],
            ),
            const SizedBox(height: 28),
            const Text('Achievements', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: darkText)),
            const SizedBox(height: 6),
            const Text('Unlock badges as you keep learning.', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 14),
            ...badges.map((badge) {
              final unlocked = badge['unlocked'] as bool;
              return Container(
                margin: const EdgeInsets.only(bottom: 11),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: unlocked ? lightPurple : const Color(0xFFEAE6F2)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: unlocked ? palePurple : const Color(0xFFF1F0F4),
                      child: Icon(badge['icon'] as IconData, color: unlocked ? purple : Colors.grey),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(badge['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, color: darkText)),
                          const SizedBox(height: 3),
                          Text(badge['detail'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded, color: unlocked ? Colors.green : Colors.grey),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _metric(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 7),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: darkText)),
          Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

// RESULTS SCREEN
class ResultScreen extends StatelessWidget {
  final String category;
  final int score;
  final int total;
  final int earnedXP;
  final VoidCallback onRetry;

  const ResultScreen({
    super.key,
    required this.category,
    required this.score,
    required this.total,
    required this.earnedXP,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total == 0 ? 0 : (score / total * 100).round();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 48,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.emoji_events_rounded, color: gold, size: 90),
                const SizedBox(height: 22),
                const Text(
                  'Quiz Completed!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  category,
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const SizedBox(height: 32),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$percentage%',
                        style: const TextStyle(
                          color: purple,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'YOUR SCORE',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        '$score / $total correct answers',
                        style: const TextStyle(
                          color: darkText,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 15),
                      const Text(
                        'XP EARNED',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '+$earnedXP XP ⚡',
                        style: const TextStyle(
                          color: purple,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Back to Home',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: onRetry,
                  child: const Text(
                    'Try Again',
                    style: TextStyle(color: purple),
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
