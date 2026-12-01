import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const EnerChiLearnApp());
}

class AppColors {
  static const navy = Color(0xFF102A43);
  static const blue = Color(0xFF1769AA);
  static const gold = Color(0xFFD6A63B);
  static const pale = Color(0xFFF4F7FA);
}

class EnerChiLearnApp extends StatelessWidget {
  const EnerChiLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ENER-CHI LEARN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.blue),
        scaffoldBackgroundColor: AppColors.pale,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
        ),
      ),
      home: const LearnHomePage(),
    );
  }
}

class SchoolLevel {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Subject> subjects;
  const SchoolLevel(this.title, this.subtitle, this.icon, this.subjects);
}

class Subject {
  final String title;
  final String description;
  final List<String> lessons;
  const Subject(this.title, this.description, this.lessons);
}

const levels = <SchoolLevel>[
  SchoolLevel('Primary Education', 'Foundational learning',
      Icons.child_care, [
    Subject('Mathematics', 'Numbers, basic operations and shapes', [
      'Whole numbers are used for counting and ordering.',
      'Addition combines quantities; subtraction finds the difference.',
      'Multiplication is repeated addition, while division shares into equal groups.',
      'Practise with everyday examples such as counting books or measuring objects.'
    ]),
    Subject('English Language', 'Reading, writing and communication', [
      'A sentence expresses a complete thought.',
      'A noun names a person, place, animal or thing.',
      'A verb tells an action or state of being.',
      'Read a short passage daily and practise explaining its main idea.'
    ]),
    Subject('Basic Science', 'Explore the natural world', [
      'Living things need resources such as water, air and nutrients.',
      'Plants use sunlight, water and carbon dioxide to make food.',
      'Observe carefully and record what you notice during simple, safe activities.'
    ]),
  ]),
  SchoolLevel('Secondary Education', 'JSS and SSS learning',
      Icons.school, [
    Subject('Mathematics', 'Algebra, geometry and statistics', [
      'An algebraic expression combines numbers, variables and operations.',
      'To solve a simple equation, use inverse operations to isolate the variable.',
      'The area of a rectangle is length multiplied by width.',
      'Check calculations by substituting your answer back into the original equation.'
    ]),
    Subject('Biology', 'Living organisms and life processes', [
      'The cell is the basic structural and functional unit of life.',
      'Plant and animal cells share structures but also have important differences.',
      'Photosynthesis converts light energy into chemical energy stored in glucose.',
      'A balanced ecosystem includes organisms interacting with one another and their environment.'
    ]),
    Subject('English Language', 'Grammar, comprehension and composition', [
      'A paragraph develops one main idea with supporting details.',
      'Use punctuation to make meaning clear.',
      'A good summary keeps key ideas and removes unnecessary repetition.',
      'Plan, draft, revise and proofread written work.'
    ]),
    Subject('Basic Technology', 'Materials, tools and technology', [
      'Technology applies knowledge and skills to solve practical problems.',
      'Choose tools that are suitable for the task and follow safety instructions.',
      'Materials have properties such as strength, flexibility and conductivity.'
    ]),
  ]),
  SchoolLevel('Tertiary Education', 'College and university study',
      Icons.account_balance, [
    Subject('Study Skills', 'Research, note-taking and academic writing', [
      'Begin research by defining a focused question.',
      'Evaluate sources for authority, relevance, accuracy and date.',
      'Keep careful records of sources and cite ideas that are not your own.',
      'Organise an academic paper with a clear introduction, main discussion and conclusion.'
    ]),
    Subject('Computer Studies', 'Digital literacy and computing concepts', [
      'Hardware refers to the physical parts of a computer.',
      'Software consists of programs and instructions used by a computer.',
      'An operating system manages hardware resources and provides services to applications.',
      'Protect accounts with unique passwords and multi-factor authentication where available.'
    ]),
    Subject('Entrepreneurship', 'Business ideas and planning', [
      'A business idea should address a real customer need.',
      'Market research helps identify customers, alternatives and demand.',
      'A simple budget lists expected costs, income and cash needs.',
      'Review assumptions regularly and make decisions using evidence.'
    ]),
  ]),
];

class LearnHomePage extends StatefulWidget {
  const LearnHomePage({super.key});

  @override
  State<LearnHomePage> createState() => _LearnHomePageState();
}

class _LearnHomePageState extends State<LearnHomePage> {
  int tab = 0;
  BannerAd? banner;
  bool bannerLoaded = false;

  // Google's official test banner unit. Replace only after creating your
  // own AdMob app/ad unit. Never click your own live ads.
  static const testBannerId = 'ca-app-pub-3940256099942544/6300978111';

  @override
  void initState() {
    super.initState();
    banner = BannerAd(
      adUnitId: testBannerId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => bannerLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (mounted) setState(() => bannerLoaded = false);
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardTab(),
      const LevelsTab(),
      const PracticeTab(),
      const AboutTab(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('ENER-CHI LEARN',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: .4)),
      ),
      body: Column(children: [
        Expanded(child: pages[tab]),
        if (bannerLoaded && banner != null)
          SizedBox(
            width: banner!.size.width.toDouble(),
            height: banner!.size.height.toDouble(),
            child: AdWidget(ad: banner!),
          ),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: 'Learn'),
          NavigationDestination(icon: Icon(Icons.quiz_outlined), label: 'Practice'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'About'),
        ],
      ),
    );
  }
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [AppColors.navy, AppColors.blue],
            begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('LEARN • PRACTISE • GROW',
              style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Text('Knowledge for every stage of learning',
              style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Explore study materials for primary, secondary and tertiary education.',
              style: TextStyle(color: Colors.white70, height: 1.4)),
          ]),
      ),
      const SizedBox(height: 20),
      const Text('Choose your learning level',
        style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      ...levels.map((level) => LevelCard(level: level)),
      const SizedBox(height: 12),
      const Text('Learning tip', style: TextStyle(fontWeight: FontWeight.bold)),
      const Card(child: Padding(
        padding: EdgeInsets.all(14),
        child: Text('Study in short, focused sessions. After reading a topic, explain the main idea in your own words.'),
      )),
    ]);
  }
}

class LevelsTab extends StatelessWidget {
  const LevelsTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Learning library',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Select a level to browse subjects and introductory lessons.'),
      const SizedBox(height: 12),
      ...levels.map((level) => LevelCard(level: level)),
    ],
  );
}

class LevelCard extends StatelessWidget {
  final SchoolLevel level;
  const LevelCard({super.key, required this.level});

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFE6EDF5),
        child: Icon(level.icon, color: AppColors.navy)),
      title: Text(level.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('${level.subjects.length} sample subjects • ${level.subtitle}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(context,
        MaterialPageRoute(builder: (_) => SubjectsPage(level: level))),
    ),
  );
}

class SubjectsPage extends StatelessWidget {
  final SchoolLevel level;
  const SubjectsPage({super.key, required this.level});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(level.title)),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Text(level.subtitle, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 12),
      ...level.subjects.map((subject) => Card(
        child: ListTile(
          title: Text(subject.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subject.description),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => LessonPage(subject: subject))),
        ),
      )),
    ]),
  );
}

class LessonPage extends StatelessWidget {
  final Subject subject;
  const LessonPage({super.key, required this.subject});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(subject.title)),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      Text(subject.description, style: Theme.of(context).textTheme.titleMedium),
      const SizedBox(height: 14),
      ...subject.lessons.asMap().entries.map((item) => Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CircleAvatar(radius: 14, backgroundColor: AppColors.navy,
              child: Text('${item.key + 1}',
                style: const TextStyle(color: Colors.white, fontSize: 12))),
            const SizedBox(width: 12),
            Expanded(child: Text(item.value, style: const TextStyle(height: 1.5))),
          ]),
        ),
      )),
    ]),
  );
}

class PracticeTab extends StatefulWidget {
  const PracticeTab({super.key});

  @override
  State<PracticeTab> createState() => _PracticeTabState();
}

class _PracticeTabState extends State<PracticeTab> {
  final questions = const [
    ('Which of these is a primary source of light for Earth?',
      ['The Moon', 'The Sun', 'A mirror', 'A book'], 1),
    ('What is 9 multiplied by 7?', ['54', '56', '63', '72'], 2),
    ('Which part of a computer carries out instructions?',
      ['CPU', 'Monitor', 'Keyboard', 'Speaker'], 0),
  ];
  int index = 0;
  int? selected;
  int score = 0;
  bool complete = false;

  void submitAnswer() {
    if (selected == null) return;
    if (selected == questions[index].$3) score++;
    if (index == questions.length - 1) {
      setState(() => complete = true);
    } else {
      setState(() { index++; selected = null; });
    }
  }

  void restart() => setState(() {
    index = 0; selected = null; score = 0; complete = false;
  });

  @override
  Widget build(BuildContext context) {
    if (complete) {
      return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.emoji_events, size: 64, color: AppColors.gold),
        const SizedBox(height: 12),
        Text('You scored $score out of ${questions.length}',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        FilledButton(onPressed: restart, child: const Text('Try again')),
      ]));
    }
    final q = questions[index];
    return ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Quick practice', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Text('Question ${index + 1} of ${questions.length}',
        style: const TextStyle(color: AppColors.blue, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(q.$1, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
      const SizedBox(height: 14),
      ...q.$2.asMap().entries.map((option) => Card(
        child: RadioListTile<int>(
          value: option.key,
          groupValue: selected,
          onChanged: (value) => setState(() => selected = value),
          title: Text(option.value),
        ),
      )),
      const SizedBox(height: 12),
      FilledButton(onPressed: selected == null ? null : submitAnswer,
        child: Text(index == questions.length - 1 ? 'Finish' : 'Next question')),
    ]);
  }
}

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: const [
      Icon(Icons.auto_stories, size: 64, color: AppColors.blue),
      SizedBox(height: 12),
      Text('About ENER-CHI LEARN',
        style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      Text('ENER-CHI LEARN is an educational learning project designed to organise study materials, subject lessons and practice questions for learners at different stages of education.',
        style: TextStyle(height: 1.5)),
      SizedBox(height: 16),
      Text('Publisher: ENER-CHI', style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      Text('This starter contains sample educational content. Review and expand lessons for the relevant curriculum before public release.'),
      SizedBox(height: 14),
      Text('Privacy policy: A public privacy-policy page must be added before collecting user information or publishing the app.',
        style: TextStyle(color: Colors.red)),
    ],
  );
}
