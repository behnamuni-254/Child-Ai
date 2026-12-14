import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const ChildAiApp());

class ChildAiApp extends StatelessWidget {
  const ChildAiApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'CHILD AI', debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)), useMaterial3: true),
    home: const ChatPage(),
  );
}

class ChatMessage {
  ChatMessage(this.text, {required this.fromUser});
  final String text;
  final bool fromUser;
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [ChatMessage('سلام! من نسخه آزمایشی CHILD AI هستم. برای شروع یک پیام بنویس.', fromUser: false)];
  bool _sending = false;

  // Configure this at build time after deploying an HTTPS backend.
  // API contract: POST /chat {"message":"..."} -> {"response":"..."}
  static const String apiBaseUrl = String.fromEnvironment('CHILD_AI_API_URL', defaultValue: '');

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() { _messages.add(ChatMessage(text, fromUser: true)); _controller.clear(); _sending = true; });
    _scrollToBottom();
    try {
      if (apiBaseUrl.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 350));
        if (!mounted) return;
        setState(() => _messages.add(ChatMessage('رابط کاربری آماده است، اما هنوز سرور هوش مصنوعی متصل نشده است. پس از راه‌اندازی API، آدرس آن باید هنگام ساخت برنامه تنظیم شود.', fromUser: false)));
      } else {
        final response = await http.post(Uri.parse('$apiBaseUrl/chat'), headers: {'Content-Type': 'application/json'}, body: jsonEncode({'message': text})).timeout(const Duration(seconds: 45));
        if (response.statusCode < 200 || response.statusCode >= 300) throw Exception('HTTP ${response.statusCode}');
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final answer = (data['response'] ?? data['reply'] ?? '').toString();
        if (answer.isEmpty) throw Exception('پاسخ سرور خالی است');
        if (!mounted) return;
        setState(() => _messages.add(ChatMessage(answer, fromUser: false)));
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _messages.add(ChatMessage('ارتباط با سرور برقرار نشد. اتصال اینترنت و آدرس API را بررسی کن.\n$e', fromUser: false)));
    } finally {
      if (mounted) { setState(() => _sending = false); _scrollToBottom(); }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  @override
  void dispose() { _controller.dispose(); _scrollController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Row(children: [CircleAvatar(radius: 17, child: Icon(Icons.auto_awesome, size: 19)), SizedBox(width: 10), Text('CHILD AI')]), actions: [IconButton(tooltip: 'درباره برنامه', icon: const Icon(Icons.info_outline), onPressed: () => showAboutDialog(context: context, applicationName: 'CHILD AI', applicationVersion: '0.1.0', children: const [Text('نمونه اولیه متن‌باز؛ اتصال واقعی به سرور هنوز نیازمند پیکربندی است.')]))]),
      body: Column(children: [
        Container(width: double.infinity, color: Theme.of(context).colorScheme.surfaceContainerHighest, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9), child: const Text('نسخه آزمایشی • رابط آماده، سرور نیازمند اتصال', style: TextStyle(fontSize: 12))),
        Expanded(child: ListView.builder(controller: _scrollController, padding: const EdgeInsets.all(14), itemCount: _messages.length, itemBuilder: (context, index) {
          final message = _messages[index];
          return Align(alignment: message.fromUser ? Alignment.centerRight : Alignment.centerLeft, child: Container(constraints: const BoxConstraints(maxWidth: 310), margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: message.fromUser ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surfaceContainer, borderRadius: BorderRadius.circular(16)), child: Text(message.text)));
        })),
        if (_sending) const Padding(padding: EdgeInsets.only(bottom: 8), child: LinearProgressIndicator()),
        SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(10, 6, 10, 10), child: Row(children: [Expanded(child: TextField(controller: _controller, minLines: 1, maxLines: 4, textInputAction: TextInputAction.send, onSubmitted: (_) => _send(), decoration: InputDecoration(hintText: 'پیامت را بنویس...', border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)), contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12)))), const SizedBox(width: 8), IconButton.filled(onPressed: _sending ? null : _send, icon: const Icon(Icons.send), tooltip: 'ارسال پیام')]))),
      ]),
    ),
  );
}
