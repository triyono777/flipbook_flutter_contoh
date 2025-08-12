import 'package:flutter/material.dart';
import 'package:page_flip/page_flip.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Flipbook',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const FlipbookScreen(),
    );
  }
}

class FlipPage {
  final String title;
  final List<String> points;

  const FlipPage({required this.title, required this.points});
}

const List<FlipPage> kEnglishLearningPages = [
  FlipPage(
    title: 'Alphabet Basics',
    points: [
      'A to Z pronunciation',
      'Vowels: A, E, I, O, U',
      'Consonants: The other 21 letters',
    ],
  ),
  FlipPage(
    title: 'Greetings',
    points: [
      'Hello! Hi! Good morning/afternoon/evening',
      'How are you? — I’m fine, thank you.',
      'Goodbye! See you later!'
    ],
  ),
  FlipPage(
    title: 'Numbers 1–10',
    points: [
      '1 one, 2 two, 3 three, 4 four, 5 five',
      '6 six, 7 seven, 8 eight, 9 nine, 10 ten',
      'Practice: Count objects around you',
    ],
  ),
  FlipPage(
    title: 'Colors',
    points: [
      'Red, Blue, Yellow, Green, Orange, Purple',
      'Black, White, Grey, Brown, Pink',
      'Sentence: The sky is blue.',
    ],
  ),
  FlipPage(
    title: 'Days of the Week',
    points: [
      'Monday, Tuesday, Wednesday, Thursday, Friday',
      'Weekend: Saturday and Sunday',
      'Question: What day is it today?',
    ],
  ),
  FlipPage(
    title: 'Common Verbs',
    points: [
      'be, have, do, go, come, see, make, like',
      'Example: I go to school. She likes music.',
      'Practice: Make 3 simple sentences',
    ],
  ),
  FlipPage(
    title: 'Simple Sentences',
    points: [
      'Subject + Verb + Object',
      'I read a book. You watch TV. We play football.',
      'Negative: I do not (don’t) read at night.',
    ],
  ),
];

class FlipbookScreen extends StatefulWidget {
  const FlipbookScreen({super.key});

  @override
  State<FlipbookScreen> createState() => _FlipbookScreenState();
}

class _FlipbookScreenState extends State<FlipbookScreen> {
  late final PageFlipController _flipController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _flipController = PageFlipController();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = kEnglishLearningPages.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('English Flipbook'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: PageFlipWidget(
                controller: _flipController,
                backgroundColor: Colors.white,
                onPageFlipped: (index) => setState(() => _currentPageIndex = index),
                children: [
                  for (final page in kEnglishLearningPages)
                    _FlipPageCard(page: page),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Previous page',
                  icon: const Icon(Icons.chevron_left),
                  onPressed:
                      _currentPageIndex > 0 ? _flipController.previousPage : null,
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Page ${_currentPageIndex + 1} of $total',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Next page',
                  icon: const Icon(Icons.chevron_right),
                  onPressed:
                      _currentPageIndex < total - 1 ? _flipController.nextPage : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FlipPageCard extends StatelessWidget {
  final FlipPage page;

  const _FlipPageCard({required this.page});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF9FAFB), Color(0xFFF3F4F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(page.title, style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ...page.points.map((p) => _Bullet(text: p)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
