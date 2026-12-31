
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ChildAiApp());
}

class ChildAiApp extends StatelessWidget {
  const ChildAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHILD AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3157A4),
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CHILD AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.hub_outlined,
                    size: 76,
                    color: Color(0xFF3157A4),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'به CHILD AI خوش آمدید',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'هوش مصنوعی آزاد، دسترس‌پذیر و مشارکتی برای همه',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 1.8),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    elevation: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: const [
                          Text(
                            'نسخه آزمایشی اولیه',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'این برنامه در مرحله آغازین توسعه است. '
                            'در گام‌های بعدی، اتصال امن به سرویس‌های '
                            'هوش مصنوعی و زیرساخت‌های مستقل اضافه خواهد شد.',
                            textAlign: TextAlign.center,
                            style: TextStyle(height: 1.8),
                          ),
                        ],
                      ),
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
