import 'package:flutter/material.dart';

void main() {
  runApp(const RahmaCourtApp());
}

class RahmaCourtApp extends StatelessWidget {
  const RahmaCourtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'محكمة رحمة العليا',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),
      home: const SplashScreen(),
    );
  }
}

/* ================= SPLASH ================= */

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xffFFF0F5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.gavel, size: 90, color: Colors.pink),
            SizedBox(height: 10),
            Text(
              "⚖️ محكمة رحمة العليا",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text("نظام المشاعر بدأ التشغيل ❤️"),
          ],
        ),
      ),
    );
  }
}

/* ================= HOME ================= */

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void open(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Widget card(BuildContext context, String title, IconData icon, Widget page) {
    return GestureDetector(
      onTap: () => open(context, page),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xffFF9A9E), Color(0xffFAD0C4)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              blurRadius: 8,
              color: Colors.black12,
            )
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 42, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⚖️ محكمة رحمة العليا"),
        centerTitle: true,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          card(context, "💬 المراسلات", Icons.chat, const ChatScreen()),
          card(context, "⚖️ المحكمة", Icons.gavel, const CourtScreen()),
          card(context, "📸 الذكريات", Icons.photo, const MemoriesScreen()),
          card(context, "❤️ الحب", Icons.favorite, const LoveScreen()),
          card(context, "🏆 السلوك", Icons.emoji_events, const BehaviorScreen()),
          card(context, "🔐 السر", Icons.lock, const SecretScreen()),
        ],
      ),
    );
  }
}

/* ================= CHAT ================= */

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController c = TextEditingController();

  List<Map<String, String>> msgs = [
    {"s": "rahma", "t": "زعلانة 😒"},
    {"s": "islam", "t": "حقك عليا ❤️"},
  ];

  void send() {
    if (c.text.isEmpty) return;

    setState(() {
      msgs.add({"s": "islam", "t": c.text});
    });

    c.clear();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        msgs.add({"s": "rahma", "t": "لسه بفكر 😌"});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("💬 المراسلات")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: msgs.map((m) {
                bool me = m["s"] == "islam";

                return Align(
                  alignment:
                      me ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(6),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: me ? Colors.pink[200] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(m["t"]!),
                  ),
                );
              }).toList(),
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: c)),
              IconButton(onPressed: send, icon: const Icon(Icons.send))
            ],
          )
        ],
      ),
    );
  }
}

/* ================= COURT ================= */

class CourtScreen extends StatefulWidget {
  const CourtScreen({super.key});

  @override
  State<CourtScreen> createState() => _CourtScreenState();
}

class _CourtScreenState extends State<CourtScreen> {
  String verdict = "قيد المراجعة ⚖️";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("⚖️ المحكمة")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("رحمة 👑 ضد إسلام 👨"),
            const SizedBox(height: 15),
            Text(verdict,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(
                  () => verdict = "تم قبول الاعتذار ❤️"),
              child: const Text("قبول"),
            ),
            ElevatedButton(
              onPressed: () => setState(
                  () => verdict = "تم الرفض 😠"),
              child: const Text("رفض"),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= LOVE ================= */

class LoveScreen extends StatelessWidget {
  const LoveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "❤️ إنتِ الأمان الحقيقي",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

/* ================= MEMORIES ================= */

class MemoriesScreen extends StatefulWidget {
  const MemoriesScreen({super.key});

  @override
  State<MemoriesScreen> createState() => _MemoriesScreenState();
}

class _MemoriesScreenState extends State<MemoriesScreen> {
  List<String> mem = [
    "أول لقاء ❤️",
    "ضحك 😂",
    "زعل واتصلح 😅"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("📸 الذكريات")),
      body: ListView(
        children: mem
            .map((e) => ListTile(
                  leading: const Icon(Icons.favorite,
                      color: Colors.pink),
                  title: Text(e),
                ))
            .toList(),
      ),
    );
  }
}

/* ================= BEHAVIOR ================= */

class BehaviorScreen extends StatefulWidget {
  const BehaviorScreen({super.key});

  @override
  State<BehaviorScreen> createState() => _BehaviorScreenState();
}

class _BehaviorScreenState extends State<BehaviorScreen> {
  int points = 70;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🏆 السلوك")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("النقاط: $points ❤️",
              style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          LinearProgressIndicator(value: points / 100),
        ],
      ),
    );
  }
}

/* ================= SECRET ================= */

class SecretScreen extends StatefulWidget {
  const SecretScreen({super.key});

  @override
  State<SecretScreen> createState() => _SecretScreenState();
}

class _SecretScreenState extends State<SecretScreen> {
  final TextEditingController c = TextEditingController();
  String msg = "ادخل كلمة السر";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🔐 السر")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(msg),
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(controller: c),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                msg = c.text == "Rahma"
                    ? "❤️ مرحبًا بالقاضية"
                    : "❌ خطأ";
              });
            },
            child: const Text("دخول"),
          )
        ],
      ),
    );
  }
}
