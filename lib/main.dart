
import 'package:flutter/material.dart';

void main() {
  runApp(const FinoraApp());
}

const Color lavender = Color(0xFFF7F3FF);
const Color purple = Color(0xFF6546C8);
const Color lightPurple = Color(0xFFB69AF5);
const Color gold = Color(0xFFFFD477);
const Color darkText = Color(0xFF29213D);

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
      ),
      home: const QuizHomeScreen(),
    );
  }
}

class QuizHomeScreen extends StatefulWidget {
  const QuizHomeScreen({super.key});

  @override
  State<QuizHomeScreen> createState() => _QuizHomeScreenState();
}

class _QuizHomeScreenState extends State<QuizHomeScreen> {
  String selectedCategory = 'Budgeting';

  final List<Map<String, dynamic>> categories = [
    {'name': 'Budgeting', 'icon': Icons.account_balance_wallet},
    {'name': 'Saving', 'icon': Icons.savings},
    {'name': 'Banking & Interest', 'icon': Icons.account_balance},
    {'name': 'Digital Safety', 'icon': Icons.security},
    {'name': 'Loans', 'icon': Icons.payments},
    {'name': 'Investments', 'icon': Icons.trending_up},
  ];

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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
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
                    child: Icon(Icons.person, color: purple),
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
                    child: statCard(
                      Icons.bolt,
                      'YOUR XP',
                      '120 XP',
                      gold,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: statCard(
                      Icons.local_fire_department,
                      'DAILY STREAK',
                      '3 Days',
                      lightPurple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Your learning journey',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: darkText,
                    ),
                  ),
                  Text(
                    '40%',
                    style: TextStyle(
                      color: purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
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
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.4,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected =
                      selectedCategory == category['name'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category['name'];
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
                            category['icon'],
                            color: isSelected ? Colors.white : purple,
                            size: 28,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            category['name'],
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
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Starting $selectedCategory quiz soon!',
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Start Quiz →',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statCard(
    IconData icon,
    String title,
    String value,
    Color iconColor,
  ) {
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
