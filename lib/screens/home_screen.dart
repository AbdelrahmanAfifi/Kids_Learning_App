import 'package:flutter/material.dart';
import 'learning_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background color similar to the design in the PDF
      backgroundColor: const Color(0xFFE1F5FE),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              const SizedBox(height: 50),
              // Main Title
              const Text(
                'Choose What To Learn',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0277BD),
                ),
              ),
              const SizedBox(height: 40),

              // Animals Category
              _buildCategoryCard(
                context,
                title: 'Animals',
                icon: Icons.pets, // Representing the Lion/Animal icon
                backgroundColor: const Color(0xFFF9A825), // Orange color from design
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LearnAnimalsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Colors Category
              _buildCategoryCard(
                context,
                title: 'Colors',
                icon: Icons.palette, // Paint palette icon
                backgroundColor: const Color(0xFF66BB6A), // Green color from design
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LearnColorsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Numbers Category
              _buildCategoryCard(
                context,
                title: 'Numbers',
                icon: Icons.format_list_numbered, // "123" icon
                backgroundColor: const Color(0xFF7E57C2), // Purple color from design
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LearnNumbersScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Quiz Button
              SizedBox(
                width: 200,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFF0277BD), width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Quiz',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0277BD),
                    ),
                  ),
                ),
              ),

              const Spacer(),
              // Cloud decoration at the bottom (optional, based on design)
              Opacity(
                opacity: 0.5,
                child: Icon(Icons.cloud, size: 100, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context, {
        required String title,
        required IconData icon,
        required Color backgroundColor,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon Circle
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.white24,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 35, color: Colors.white),
            ),
            const SizedBox(width: 20),
            // Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            // Arrow Icon
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
