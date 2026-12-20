import 'package:flutter/material.dart';

const purple = Color(0xFF7655E8);
const pink = Color(0xFFFF6EAA);
const bg = Color(0xFFF7F5FC);

void main() => runApp(const PlayVibeApp());

class PlayVibeApp extends StatelessWidget {
  const PlayVibeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PlayVibe',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple),
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [
    HomePage(), RoomsPage(), GamesPage(), FamilyPage(), ProfilePage()
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: pages[tab]),
    bottomNavigationBar: NavigationBar(
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFEAE3FF),
      selectedIndex: tab,
      onDestinationSelected: (v) => setState(() => tab = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.mic_none), label: 'Rooms'),
        NavigationDestination(icon: Icon(Icons.sports_esports), label: 'Games'),
        NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Family'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Me'),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Row(children: [
        const CircleAvatar(
          backgroundColor: purple,
          child: Icon(Icons.person, color: Colors.white),
        ),
        const SizedBox(width: 10),
        const Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome to PlayVibe',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Meet friends • Play • Have fun'),
          ]),
        const Spacer(),
        const Icon(Icons.mail_outline),
      ]),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [purple, pink]),
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('PLAYVIBE PARTY',
              style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            Text('Your fun starts here!',
              style: TextStyle(color: Colors.white,
                fontSize: 25, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Join voice rooms and play with friends',
              style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      const SizedBox(height: 24),
      const Text('Quick Access',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      Row(children: [
        _quick(Icons.mic, 'Voice Rooms', purple),
        _quick(Icons.sports_esports, 'Games', pink),
        _quick(Icons.wallet, 'Wallet', Colors.orange),
      ]),
      const SizedBox(height: 24),
      const Text('Popular Voice Rooms',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      _room('🎤 Friendship Lounge', '24 people online'),
      _room('💕 Love & Music', '18 people online'),
      _room('🎮 Gaming Party', '12 people online'),
      _room('🌟 India Chill Zone', '32 people online'),
    ],
  );

  Widget _quick(IconData icon, String label, Color color) =>
    Expanded(child: Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 11)),
      ]),
    ));

  Widget _room(String name, String users) => Card(
    color: Colors.white,
    child: ListTile(
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFEAE3FF),
        child: Icon(Icons.mic, color: purple),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(users),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    ),
  );
}

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Voice Rooms',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      _roomCard('🎤 Music & Friendship', '28 people', purple),
      _roomCard('💕 Love Chat', '16 people', pink),
      _roomCard('🎮 Gaming Lounge', '12 people', Colors.blue),
      _roomCard('🌟 India Party', '35 people', Colors.orange),
      _roomCard('🌙 Night Owls', '9 people', Colors.teal),
    ],
  );

  Widget _roomCard(String name, String count, Color color) => Card(
    color: Colors.white,
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(Icons.mic, color: color),
      ),
      title: Text(name),
      subtitle: Text('$count online'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    ),
  );
}

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('Games',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [purple, pink]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('OMC CARD GAME',
              style: TextStyle(color: Colors.white70)),
            SizedBox(height: 8),
            Text('Play with friends!',
              style: TextStyle(color: Colors.white,
                fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Choose your entry and join the fun',
              style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      const SizedBox(height: 20),
      _game('🃏', 'OMC Card Game', 'Play and compete'),
      _game('🎲', 'Ludo Party', 'Play with your friends'),
      _game('🎯', 'Lucky Challenge', 'Test your luck'),
      _game('🎮', 'Mini Games', 'More fun together'),
    ],
  );

  Widget _game(String emoji, String name, String subtitle) => Card(
    color: Colors.white,
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFEAE3FF),
        child: Text(emoji, style: const TextStyle(fontSize: 23)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.play_circle_fill, color: purple, size: 30),
    ),
  );
}

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('My Family',
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [purple, pink]),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Column(
          children: [
            Icon(Icons.groups, color: Colors.white, size: 50),
            Text('PlayVibe Family',
              style: TextStyle(color: Colors.white,
                fontSize: 23, fontWeight: FontWeight.bold)),
            Text('Together we are stronger!',
              style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
      const SizedBox(height: 20),
      _item(Icons.people, 'Family Members', 'Meet your family'),
      _item(Icons.card_giftcard, 'Family Gifts', 'Send gifts to members'),
      _item(Icons.star, 'Family Level', 'Level and rewards'),
      _item(Icons.task_alt, 'Daily Tasks', 'Earn rewards'),
    ],
  );

  Widget _item(IconData icon, String title, String sub) => Card(
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: purple),
      title: Text(title),
      subtitle: Text(sub),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    ),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Center(
        child: Column(
          children: [
            CircleAvatar(
              radius: 45,
              backgroundColor: purple,
              child: Icon(Icons.person, color: Colors.white, size: 50),
            ),
            SizedBox(height: 12),
            Text('PlayVibe User',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('ID: 100001'),
            SizedBox(height: 16),
          ],
        ),
      ),
      Card(
        color: Colors.white,
        child: const Padding(
          padding: EdgeInsets.all(18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(children: [Text('0'), Text('Friends')]),
              Column(children: [Text('0'), Text('Followers')]),
              Column(children: [Text('0'), Text('Gifts')]),
            ],
          ),
        ),
      ),
      const SizedBox(height: 18),
      _profileItem(Icons.account_balance_wallet, 'My Wallet'),
      _profileItem(Icons.card_giftcard, 'My Gifts'),
      _profileItem(Icons.favorite, 'My Friends'),
      _profileItem(Icons.settings, 'Settings'),
      _profileItem(Icons.shield, 'Privacy & Security'),
    ],
  );

  Widget _profileItem(IconData icon, String title) => Card(
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: purple),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    ),
  );
}
