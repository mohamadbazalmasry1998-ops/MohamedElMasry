import 'package:flutter/material.dart';

void main() => runApp(const MohamedAI());

const bg = Color(0xFF0B1020);
const panel = Color(0xFF151D32);
const blue = Color(0xFF4385FF);
const purple = Color(0xFF9167FF);

class MohamedAI extends StatelessWidget {
  const MohamedAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'محمد المصري AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int tab = 0;

  final pages = const [
    HomePage(),
    ChatPage(),
    ToolsPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: pages[tab]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: blue.withValues(alpha: .22),
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'محادثة'),
            NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'الأدوات'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'الإعدادات'),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [blue, purple]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.auto_awesome, size: 28),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('محمد المصري AI', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                Text('مساعدك الذكي', style: TextStyle(color: Colors.white60)),
              ],
            ),
            const Spacer(),
            IconButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage())),
              icon: const Icon(Icons.add_comment_outlined),
              tooltip: 'محادثة جديدة',
            ),
          ],
        ),
        const SizedBox(height: 28),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF183B78), Color(0xFF39245F)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome, size: 32),
              SizedBox(height: 14),
              Text('أهلاً بك 👋', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('أنا محمد المصري AI. مساعدك للكتابة والتعلم والإبداع وتنظيم أفكارك.'),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('ماذا تريد أن تفعل اليوم؟', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: const [
            ServiceCard('محادثة ذكية', Icons.chat, blue),
            ServiceCard('إنشاء الصور', Icons.image_outlined, purple),
            ServiceCard('تحليل الملفات', Icons.picture_as_pdf, Color(0xFF20A98A)),
            ServiceCard('المساعد الصوتي', Icons.mic_none, Color(0xFFE49B43)),
            ServiceCard('تحليل الصور', Icons.document_scanner, Color(0xFF4CA7C9)),
            ServiceCard('البحث على الإنترنت', Icons.travel_explore, Color(0xFF8C78D9)),
          ],
        ),
        const SizedBox(height: 18),
        const Text('ابدأ بسؤال جديد', style: TextStyle(color: Colors.white60)),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  const ServiceCard(this.title, this.icon, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 13),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('قريباً بعد ربط الخدمة', style: TextStyle(fontSize: 11, color: Colors.white54)),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[];

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      controller.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('واجهة المحادثة جاهزة؛ يلزم ربط خادم الذكاء الاصطناعي لتوليد الردود.')),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(18),
          child: Row(children: [
            Icon(Icons.auto_awesome, color: blue),
            SizedBox(width: 10),
            Text('محادثة جديدة', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          ]),
        ),
        Expanded(
          child: messages.isEmpty
              ? const Center(child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.forum_outlined, size: 55, color: purple),
                    SizedBox(height: 14),
                    Text('ابدأ محادثتك مع محمد المصري AI'),
                    SizedBox(height: 6),
                    Text('اكتب رسالتك في الأسفل', style: TextStyle(color: Colors.white54)),
                  ],
                ))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: messages.length,
                  itemBuilder: (_, i) => Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
                      child: Text(messages[i]),
                    ),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
          child: Row(children: [
            IconButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('رفع الملفات يحتاج إضافة خدمة الملفات.'))), icon: const Icon(Icons.attach_file)),
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => send(),
                decoration: InputDecoration(
                  hintText: 'اكتب رسالتك...',
                  filled: true,
                  fillColor: panel,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: send,
              style: IconButton.styleFrom(backgroundColor: blue),
              icon: const Icon(Icons.send),
            ),
          ]),
        ),
      ],
    );
  }
}

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = [
      ['إنشاء الصور', Icons.palette_outlined],
      ['قراءة PDF والملفات', Icons.picture_as_pdf_outlined],
      ['فهم الصور', Icons.image_search_outlined],
      ['تحويل الصوت إلى نص', Icons.mic_none],
      ['قراءة الردود صوتياً', Icons.volume_up_outlined],
      ['البحث على الإنترنت', Icons.language],
      ['تحليل الفيديو', Icons.video_library_outlined],
    ];
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('الأدوات والمميزات', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        for (final item in tools)
          Card(
            color: panel,
            child: ListTile(
              leading: Icon(item[1] as IconData, color: purple),
              title: Text(item[0] as String),
              subtitle: const Text('تحتاج ربط الخدمة لتعمل'),
              trailing: const Icon(Icons.lock_outline, size: 18),
            ),
          ),
      ],
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: const [
        Text('الإعدادات', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        SizedBox(height: 18),
        Card(color: panel, child: ListTile(leading: Icon(Icons.palette_outlined), title: Text('المظهر'), subtitle: Text('الوضع الداكن'))),
        Card(color: panel, child: ListTile(leading: Icon(Icons.language), title: Text('اللغة'), subtitle: Text('العربية'))),
        Card(color: panel, child: ListTile(leading: Icon(Icons.volume_up_outlined), title: Text('الصوت'), subtitle: Text('إعدادات القراءة الصوتية ستضاف لاحقاً'))),
        Card(color: panel, child: ListTile(leading: Icon(Icons.accessibility_new), title: Text('إمكانية الوصول'), subtitle: Text('خيارات تسهيل الاستخدام ستضاف لاحقاً'))),
        Card(color: panel, child: ListTile(leading: Icon(Icons.privacy_tip_outlined), title: Text('الخصوصية والأمان'))),
        Card(color: panel, child: ListTile(leading: Icon(Icons.info_outline), title: Text('عن التطبيق'), subtitle: Text('محمد المصري AI'))),
      ],
    );
  }
}
