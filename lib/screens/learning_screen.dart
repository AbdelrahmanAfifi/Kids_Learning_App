import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class LearnAnimalsScreen extends StatelessWidget {
  const LearnAnimalsScreen({super.key});

  static const List<LearningItem> _animals = [
    LearningItem(
      name: 'Dog',
      imageAsset: 'assets/images/animals/dog.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Cat',
      imageAsset: 'assets/images/animals/cat.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Giraffe',
      imageAsset: 'assets/images/animals/giraffe.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Lion',
      imageAsset: 'assets/images/animals/lion.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Kangaroo',
      imageAsset: 'assets/images/animals/kangaroo.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Monkey',
      imageAsset: 'assets/images/animals/monkey.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Panda',
      imageAsset: 'assets/images/animals/panda.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Tiger',
      imageAsset: 'assets/images/animals/tiger.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Zebra',
      imageAsset: 'assets/images/animals/zebra.png',
      fallbackIcon: Icons.pets,
    ),
    LearningItem(
      name: 'Elephant',
      imageAsset: 'assets/images/animals/elephant.png',
      fallbackIcon: Icons.pets,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return const LearningScreen(
      title: 'Learn Animals',
      accentColor: Colors.blueAccent,
      buttonColor: Color(0xFFF57C00),
      items: _animals,
    );
  }
}

class LearnColorsScreen extends StatelessWidget {
  const LearnColorsScreen({super.key});

  static const List<LearningItem> _colors = [
    LearningItem(name: 'Red', displayColor: Colors.red),
    LearningItem(name: 'Blue', displayColor: Colors.blue),
    LearningItem(name: 'Green', displayColor: Colors.green),
    LearningItem(name: 'Yellow', displayColor: Colors.yellow),
    LearningItem(name: 'Orange', displayColor: Colors.orange),
    LearningItem(name: 'Purple', displayColor: Colors.purple),
    LearningItem(name: 'Pink', displayColor: Colors.pink),
    LearningItem(name: 'Brown', displayColor: Colors.brown),
    LearningItem(name: 'Black', displayColor: Colors.black),
    LearningItem(name: 'White', displayColor: Colors.white),
  ];

  @override
  Widget build(BuildContext context) {
    return const LearningScreen(
      title: 'Learn Colors',
      accentColor: Colors.green,
      buttonColor: Color(0xFFF57C00),
      items: _colors,
    );
  }
}

class LearnNumbersScreen extends StatelessWidget {
  const LearnNumbersScreen({super.key});

  static const List<LearningItem> _numbers = [
    LearningItem(name: 'One', textValue: '1'),
    LearningItem(name: 'Two', textValue: '2'),
    LearningItem(name: 'Three', textValue: '3'),
    LearningItem(name: 'Four', textValue: '4'),
    LearningItem(name: 'Five', textValue: '5'),
    LearningItem(name: 'Six', textValue: '6'),
    LearningItem(name: 'Seven', textValue: '7'),
    LearningItem(name: 'Eight', textValue: '8'),
    LearningItem(name: 'Nine', textValue: '9'),
    LearningItem(name: 'Ten', textValue: '10'),
  ];

  @override
  Widget build(BuildContext context) {
    return const LearningScreen(
      title: 'Learn Numbers',
      accentColor: Colors.purple,
      buttonColor: Color(0xFFF57C00),
      items: _numbers,
    );
  }
}

class LearningScreen extends StatefulWidget {
  final String title;
  final Color accentColor;
  final Color buttonColor;
  final List<LearningItem> items;

  const LearningScreen({
    super.key,
    required this.title,
    required this.accentColor,
    required this.buttonColor,
    required this.items,
  });

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  int _currentIndex = 0;

  LearningItem get _currentItem => widget.items[_currentIndex];

  @override
  void initState() {
    super.initState();
    _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setPitch(1.0);
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _speak() async {
    await _flutterTts.speak(_currentItem.spokenText);
  }

  void _next() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % widget.items.length;
    });
  }

  void _previous() {
    setState(() {
      _currentIndex =
          (_currentIndex - 1 + widget.items.length) % widget.items.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: widget.accentColor,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        color: Colors.white,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Text(
                'Learning Screen',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: widget.accentColor,
                ),
              ),
              const SizedBox(height: 40),
              _LearningDisplayCard(
                item: _currentItem,
                accentColor: widget.accentColor,
              ),
              const SizedBox(height: 30),
              Text(
                _currentItem.labelText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: _currentItem.textValue == null ? 52 : 42,
                  fontWeight: FontWeight.bold,
                  color: widget.accentColor,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _speak,
                icon: const Icon(Icons.volume_up, size: 32),
                label: const Text(
                  'Hear Sound',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.buttonColor,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _NavigationButton(
                      label: 'Previous',
                      icon: Icons.arrow_back_ios,
                      color: widget.accentColor,
                      onPressed: _previous,
                    ),
                    _NavigationButton(
                      label: 'Next',
                      icon: Icons.arrow_forward_ios,
                      color: widget.accentColor,
                      onPressed: _next,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LearningDisplayCard extends StatelessWidget {
  final LearningItem item;
  final Color accentColor;

  const _LearningDisplayCard({
    required this.item,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        color: item.displayColor ?? accentColor.withOpacity(0.14),
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: item.displayColor == Colors.white ? accentColor : accentColor,
          width: 6,
        ),
      ),
      child: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    if (item.imageAsset != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: Image.asset(
          item.imageAsset!,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return _FallbackContent(item: item);
          },
        ),
      );
    }

    if (item.textValue != null) {
      return Center(
        child: Text(
          item.textValue!,
          style: TextStyle(
            fontSize: 120,
            fontWeight: FontWeight.bold,
            color: accentColor,
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _FallbackContent extends StatelessWidget {
  final LearningItem item;

  const _FallbackContent({required this.item});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.fallbackIcon, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 10),
          Text(
            item.name,
            style: TextStyle(fontSize: 24, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

class _NavigationButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _NavigationButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 18)),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        backgroundColor: color.withOpacity(0.1),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        side: BorderSide(color: color, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}

class LearningItem {
  final String name;
  final String? imageAsset;
  final Color? displayColor;
  final String? textValue;
  final IconData fallbackIcon;

  const LearningItem({
    required this.name,
    this.imageAsset,
    this.displayColor,
    this.textValue,
    this.fallbackIcon = Icons.school,
  });

  String get labelText => textValue == null ? name : 'Number $textValue';

  String get spokenText => name;
}
