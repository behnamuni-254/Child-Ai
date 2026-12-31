import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ChildAiApp());
}

const Color brandBlue = Color(0xFF3157A4);
const Color pageBackground = Color(0xFFF5F7FC);

class ChildAiApp extends StatelessWidget {
  const ChildAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHILD AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brandBlue),
        scaffoldBackgroundColor: pageBackground,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _start(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const StartPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CHILD AI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
        backgroundColor: pageBackground,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7EDFA),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: const Icon(
                      Icons.hub_rounded,
                      size: 66,
                      color: brandBlue,
                    ),
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'به CHILD AI خوش آمدید',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17233D),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'هوش مصنوعی آزاد، دسترس‌پذیر و مشارکتی برای همه',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.9,
                      color: Color(0xFF536078),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                      side: const BorderSide(
                        color: Color(0xFFE5EAF3),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(
                            Icons.rocket_launch_outlined,
                            size: 30,
                            color: brandBlue,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'نسخه آزمایشی اولیه',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'CHILD AI در آغاز مسیر توسعه است. '
                            'امکانات هوشمند و اتصال امن در مراحل بعدی '
                            'به‌صورت تدریجی به برنامه اضافه خواهند شد.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              height: 1.9,
                              color: Color(0xFF536078),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: FilledButton.icon(
                      onPressed: () => _start(context),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text(
                        'شروع کنیم',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: brandBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'رایگان و متن‌باز • در حال توسعه',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF7B8497),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شروع مسیر'),
        centerTitle: true,
        backgroundColor: pageBackground,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 10),
            const Text(
              'آینده‌ای هوشمند و امن را با هم می‌سازیم',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17233D),
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'این بخش‌ها در نقشه راه CHILD AI قرار دارند و '
              'به‌تدریج توسعه داده می‌شوند.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF536078),
                height: 1.8,
              ),
            ),
            const SizedBox(height: 26),
            const FeatureCard(
              icon: Icons.smart_toy_outlined,
              title: 'دستیار هوشمند',
              description: 'هسته هوش مصنوعی و ابزارهای گفتگو.',
            ),
            const FeatureCard(
              icon: Icons.lock_outline_rounded,
              title: 'اتصال امن',
              description: 'ارتباط رمزگذاری‌شده و احراز هویت کاربران.',
            ),
            const FeatureCard(
              icon: Icons.privacy_tip_outlined,
              title: 'حریم خصوصی',
              description: 'حفاظت از داده‌ها و کنترل دسترسی.',
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF0FC),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: brandBlue,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'این قابلیت‌ها هنوز فعال نیستند؛ این صفحه '
                      'نمایی از مسیر توسعه آینده برنامه است.',
                      style: TextStyle(
                        height: 1.7,
                        color: Color(0xFF30466F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(
          color: Color(0xFFE5EAF3),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xFFE7EDFA),
          child: Icon(icon, color: brandBlue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            description,
            style: const TextStyle(height: 1.6),
          ),
        ),
        trailing: const Text(
          'در دست توسعه',
          style: TextStyle(
            fontSize: 11,
            color: brandBlue,
          ),
        ),
      ),
    );
  }
}
