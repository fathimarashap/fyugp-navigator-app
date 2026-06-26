import 'package:flutter/material.dart';
import 'cgpa_calculator.dart';
import 'screens/semester_picker_screen.dart';
import 'screens/course_structure_screen.dart';
import 'screens/chatbot_screen.dart';
import 'screens/fourth_year_screen.dart';

void main() {
  runApp(const FYUGPNavigator());
}

class FYUGPNavigator extends StatelessWidget {
  const FYUGPNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FYUGP Navigator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> sections = [
      {'title': 'Course Structure', 'icon': Icons.book_rounded, 'color': const Color(0xFF86E3CE)},
      {'title': 'Syllabus', 'icon': Icons.article_rounded, 'color': const Color(0xFFD0E6A5)},
      {'title': 'CGPA Calculator', 'icon': Icons.calculate_rounded, 'color': const Color(0xFFFFDD94)},
      {'title': 'Fourth Year Guide', 'icon': Icons.school_rounded, 'color': const Color(0xFFFA897B)},
      {'title': 'AI Chatbot', 'icon': Icons.chat_rounded, 'color': const Color(0xFFCCABD8)},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'FYUGP Navigator',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
              ),
              const SizedBox(height: 4),
              const Text(
                'For BSc Computer Science Honours',
                style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: sections.length,
                  itemBuilder: (context, index) {
                    final section = sections[index];
                    return AnimatedCard(
                      title: section['title'],
                      icon: section['icon'],
                      color: section['color'],
                      onTap: () => _navigate(context, section['title']),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigate(BuildContext context, String title) {
    if (title == 'CGPA Calculator') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const CGPACalculator()));
    } else if (title == 'Syllabus') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const SemesterPickerScreen()));
    } else if (title == 'Course Structure') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const CourseStructureScreen()));
    } else if (title == 'AI Chatbot') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatbotScreen()));
    } else if (title == 'Fourth Year Guide') {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const FourthYearScreen()));
    }
  }
}

class AnimatedCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const AnimatedCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) => setState(() => _scale = 0.95);
  void _onTapUp(TapUpDetails details) => setState(() => _scale = 1.0);
  void _onTapCancel() => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        child: Container(
          decoration: BoxDecoration(
            color: widget.color.withOpacity(0.4),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: widget.color, width: 2),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle),
                child: Icon(widget.icon, size: 36, color: Colors.white),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF444444)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}