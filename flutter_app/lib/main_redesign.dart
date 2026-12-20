import 'package:flutter/material.dart';

void main() => runApp(const PlayVibeApp());

const cyan = Color(0xFF00C9E8);
const navy = Color(0xFF171936);

class PlayVibeApp extends StatelessWidget {
  const PlayVibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlayVibe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: cyan),
      ),
      home: const PlayVibeShell(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  void msg(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$text login setup pending')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => msg(context, 'Help'),
                child: const Text('Help'),
              ),
            ),
            const Spacer(),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: cyan,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(Icons.face, size: 85, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              'PlayVibe',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const Text('Party Game & Voice Chat'),
            const Spacer(flex: 2),
            loginButton(context, 'Sign in with Google',
                Icons.g_mobiledata, Colors.red),
            loginButton(context, 'Sign in with Facebook',
                Icons.facebook, Colors.blue),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                loginIcon(context, Icons.history, 'Last Sign'),
                const SizedBox(width: 45),
                loginIcon(context, Icons.close, 'X'),
              ],
            ),
            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Login means you agree to Terms of Service '
                'and Privacy Policy',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget loginButton(
      BuildContext context, String text, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      child: OutlinedButton(
        onPressed: () => msg(context, text),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 62),
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(width: 15),
            Text(text, style: const TextStyle(color: Colors.black)),
          ],
        ),
      ),
    );
  }

  Widget loginIcon(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: Colors.grey.shade100,
          child: IconButton(
            icon: Icon(icon, color: cyan, size: 28),
            onPressed: () => msg(context, label),
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: cyan)),
      ],
    );
  }
}

class GamesHome extends StatelessWidget {
  const GamesHome({super.key});

  static const games = [
    ['🕵️', "Who's the Spy", 'Social deduction'],
    ['🎱', 'Bingo', 'Lucky numbers'],
    ['🎤', 'Voice Room', 'Chat & sing'],
    ['🎨', 'Guess My Drawing', 'Draw & guess'],
    ['🎲', 'OMC', 'Lucky game'],
    ['🀄', 'Jackaroo', 'Play with friends'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f3fa),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xffd9c7ff),
                    child: Icon(Icons.person, color: Colors.deepPurple),
                  ),
                  const SizedBox(width: 12),
                  const Text('PlayVibe',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const Spacer(),
                  const Icon(Icons.monetization_on,
                      color: Colors.amber),
                  const Text(' 0 '),
                  const Icon(Icons.add_circle,
                      color: Colors.pink),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _Shortcut(Icons.emoji_events, 'Ranking'),
                  _Shortcut(Icons.task_alt, 'Tasks'),
                  _Shortcut(Icons.people, 'Friends'),
                  _Shortcut(Icons.event, 'Events'),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Popular Games',
                    style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: games.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final game = games[index];
                  return Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffe9d8ff),
                          Color(0xffffe1ed)
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(game[0],
                            style: const TextStyle(fontSize: 42)),
                        const SizedBox(height: 8),
                        Text(game[1],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold)),
                        Text(game[2],
                            style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Shortcut(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xffe9dcff),
          child: Icon(icon, color: Colors.deepPurple),
        ),
        const SizedBox(height: 5),
        Text(label),
      ],
    );
  }
}

class PlayVibeShell extends StatefulWidget {
  const PlayVibeShell({super.key});

  @override
  State<PlayVibeShell> createState() => _PlayVibeShellState();
}

class _PlayVibeShellState extends State<PlayVibeShell> {
  int selected = 0;

  final pages = const [
    GamesHome(),
    VoiceHome(),
    ChatHome(),
    DiscoverHome(),
    ProfileHome(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selected],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selected,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xff8151dc),
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => selected = index),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.sports_esports), label: 'WePlay'),
          BottomNavigationBarItem(
              icon: Icon(Icons.mic), label: 'Voice Room'),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble), label: 'Chats'),
          BottomNavigationBarItem(
              icon: Icon(Icons.explore), label: 'Discover'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Me'),
        ],
      ),
    );
  }
}

class VoiceHome extends StatelessWidget {
  const VoiceHome({super.key});

  @override
  Widget build(BuildContext context) => const Center(
      child: Text('Voice Rooms', style: TextStyle(fontSize: 24)));
}

class ChatHome extends StatelessWidget {
  const ChatHome({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Chats'));
}

class DiscoverHome extends StatelessWidget {
  const DiscoverHome({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('Discover Moments'));
}

class ProfileHome extends StatelessWidget {
  const ProfileHome({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: Text('My Profile'));
}
