import 'package:flutter/material.dart';

void main() => runApp(const PlayVibeApp());

class PlayVibeApp extends StatelessWidget {
  const PlayVibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlayVibe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7C4DFF)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F5FF),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final pages = const [HomePage(), RoomsPage(), GamesPage(), WalletPage(), ProfilePage(), FamilyPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.mic_none), label: 'Rooms'),
          NavigationDestination(icon: Icon(Icons.sports_esports), label: 'Games'),
          NavigationDestination(icon: Icon(Icons.diamond_outlined), label: 'Wallet'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        NavigationDestination(icon: Icon(Icons.groups_3_outlined), label: 'Family'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Row(children: [
        const Expanded(child: Text('PlayVibe', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900))),
        IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
        const CircleAvatar(child: Icon(Icons.person)),
      ]),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF7C4DFF), Color(0xFFFF72B6)]),
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Meet • Talk • Play', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Find your people in live voice rooms.', style: TextStyle(color: Colors.white)),
          SizedBox(height: 16),
          Text('🎙  Explore voice rooms  →', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ]),
      ),
      const SizedBox(height: 22),
      const SectionTitle('Popular rooms'),
      const RoomCard(name: 'Friends Lounge', topic: 'Meet new friends', members: 8, color: Color(0xFFE9DFFF)),
      const RoomCard(name: 'Music & Chill', topic: 'Songs and chatting', members: 5, color: Color(0xFFFFE0EE)),
      const RoomCard(name: 'Game Night', topic: 'Party games', members: 10, color: Color(0xFFDDF6E8)),
      const SizedBox(height: 18),
      const SectionTitle('Quick games'),
      const Wrap(spacing: 10, runSpacing: 10, children: [
        GameTile(icon: Icons.casino, title: 'Ludo'),
        GameTile(icon: Icons.quiz, title: 'Quiz'),
        GameTile(icon: Icons.draw, title: 'Draw & Guess'),
        GameTile(icon: Icons.groups, title: 'Werewolf'),
      ]),
    ],
  );
}

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const SectionTitle('Voice rooms'),
    const Text('Join a room or create your own community.'),
    const SizedBox(height: 16),
    const RoomCard(name: 'Friends Lounge', topic: 'Meet new friends', members: 8, color: Color(0xFFE9DFFF)),
    const RoomCard(name: 'Music & Chill', topic: 'Songs and chatting', members: 5, color: Color(0xFFFFE0EE)),
    const RoomCard(name: 'Game Night', topic: 'Party games', members: 10, color: Color(0xFFDDF6E8)),
    const SizedBox(height: 12),
    FilledButton.icon(onPressed: () => showDialog(context: context, builder: (_) => const CreateRoomDialog()),
      icon: const Icon(Icons.add), label: const Text('Create room')),
  ]);
}


class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const SectionTitle('Party games'),
      const Text('Play games with friends in PlayVibe'),
      const SizedBox(height: 18),
      Card(
        child: ListTile(
          leading: const CircleAvatar(
            backgroundColor: Color(0xFF673AB7),
            child: Icon(Icons.style, color: Colors.white),
          ),
          title: const Text('Oh My Card (OMC)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Classic Junior • Medium • Senior'),
          trailing: const Icon(Icons.play_arrow),
          onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const OMCModePage())),
        ),
      ),
      const SizedBox(height: 18),
      const Wrap(spacing: 12, runSpacing: 12, children: [
        GameTile(icon: Icons.casino, title: 'Ludo'),
        GameTile(icon: Icons.quiz, title: 'Quiz'),
        GameTile(icon: Icons.draw, title: 'Draw & Guess'),
        GameTile(icon: Icons.groups, title: 'Werewolf'),
      ]),
    ],
  );
}

class OMCModePage extends StatelessWidget {
  const OMCModePage({super.key});

  void openGame(BuildContext context, String mode, int entry) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => OMCGamePage(mode: mode, entry: entry),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Oh My Card')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Choose Classic Mode',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        _mode(context, 'Classic Junior', 'Free entry', 0),
        _mode(context, 'Classic Medium', '10 Coins entry', 10),
        _mode(context, 'Classic Senior', '100 Coins entry', 100),
        const SizedBox(height: 12),
        const Text('4 Players • Fun card game',
          textAlign: TextAlign.center),
        const SizedBox(height: 8),
        const Text('Demo game: online multiplayer and coin settlement are not connected yet.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.deepOrange)),
      ],
    ),
  );

  Widget _mode(BuildContext context, String name, String fee, int entry) =>
    Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE9DFFF),
          child: Icon(Icons.style, color: Colors.deepPurple),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(fee),
        trailing: const FilledButton(
          onPressed: null,
          child: Text('Select'),
        ),
        onTap: () => openGame(context, name, entry),
      ),
    );
}

class OMCGamePage extends StatefulWidget {
  final String mode;
  final int entry;
  const OMCGamePage({super.key, required this.mode, required this.entry});

  @override
  State<OMCGamePage> createState() => _OMCGamePageState();
}

class _OMCGamePageState extends State<OMCGamePage> {
  final List<String> cards = [
    '🔴 3', '🔵 5', '🟢 7', '🟡 2',
    '🔴 8', '🔵 1', '🟢 4'
  ];
  String discard = '🔴 6';
  int opponentCards = 7;

  void drawCard() {
    setState(() {
      cards.add('🟡 ${cards.length + 1}');
    });
  }

  void playCard(String card) {
    setState(() {
      discard = card;
      cards.remove(card);
      opponentCards = opponentCards > 1 ? opponentCards - 1 : 7;
    });
    if (cards.isEmpty) {
      showDialog(context: context, builder: (_) => AlertDialog(
        title: const Text('You won!'),
        content: Text('Demo win. Entry: ${widget.entry} Coins. '
            'Winning cap depends on your balance before entry.'),
        actions: [
          TextButton(onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
          }, child: const Text('Close')),
        ],
      ));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.mode)),
    body: Column(
      children: [
        const SizedBox(height: 12),
        const Text('Player 2  •  7 Cards'),
        const CircleAvatar(child: Icon(Icons.person)),
        const Spacer(),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          Column(children: const [
            CircleAvatar(child: Icon(Icons.person)),
            Text('Player 3'),
            Text('7 Cards'),
          ]),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              const Text('Discard'),
              Text(discard, style: const TextStyle(fontSize: 35)),
            ]),
          ),
          Column(children: const [
            CircleAvatar(child: Icon(Icons.person)),
            Text('Player 4'),
            Text('7 Cards'),
          ]),
        ]),
        const Spacer(),
        Text('Your Cards (${cards.length})',
          style: const TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(
          height: 90,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: cards.toList().map((card) => Padding(
              padding: const EdgeInsets.all(5),
              child: FilledButton(
                onPressed: () => playCard(card),
                child: Text(card, style: const TextStyle(fontSize: 19)),
              ),
            )).toList(),
          ),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          FilledButton.tonal(
            onPressed: drawCard,
            child: const Text('Draw Card'),
          ),
          FilledButton(
            onPressed: cards.isNotEmpty ? () => playCard(cards.first) : null,
            child: const Text('Play Card'),
          ),
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('UNO!')),
            ),
            icon: const Icon(Icons.campaign),
            tooltip: 'UNO',
          ),
        ]),
        const SizedBox(height: 20),
      ],
    ),
  );
}

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const SectionTitle('Coin Wallet'),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: const [
            Icon(Icons.monetization_on, size: 55, color: Colors.amber),
            SizedBox(height: 10),
            Text('10,000 Coins',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text('PlayVibe Coin Balance'),
          ]),
        ),
      ),
      const SizedBox(height: 20),
      const SectionTitle('Deposit Coins'),
      _coinPackage('1,000 Coins', '₹49'),
      _coinPackage('5,000 Coins', '₹199'),
      _coinPackage('10,000 Coins', '₹399'),
      _coinPackage('50,000 Coins', '₹1,499'),
      const SizedBox(height: 20),
      const ListTile(
        leading: Icon(Icons.card_giftcard),
        title: Text('Send Coins & Gifts'),
        subtitle: Text('Coming soon'),
      ),
    ],
  );

  Widget _coinPackage(String coins, String price) => Card(
    child: ListTile(
      leading: const Icon(Icons.monetization_on, color: Colors.amber, size: 35),
      title: Text(coins, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(price),
      trailing: FilledButton(
        onPressed: () => {},
        child: const Text('Deposit'),
      ),
    ),
  );
}


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const SectionTitle('My profile'),
      const SizedBox(height: 16),

      const Center(
        child: CircleAvatar(
          radius: 48,
          backgroundColor: Color(0xFFE8DFFF),
          child: Icon(Icons.person, size: 50),
        ),
      ),

      const SizedBox(height: 12),

      const Center(
        child: Text('Guest Player',
          style: TextStyle(fontSize: 22,
            fontWeight: FontWeight.bold)),
      ),

      const Center(child: Text('ID: DEMO-001')),

      const SizedBox(height: 20),

      Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              const Icon(Icons.diamond,
                color: Colors.pink, size: 38),
              const SizedBox(width: 15),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('My Charms',
                    style: TextStyle(fontSize: 16,
                      fontWeight: FontWeight.bold)),
                  Text('0 Charms collected',
                    style: TextStyle(fontSize: 20,
                      color: Colors.pink)),
                ],
              ),
            ],
          ),
        ),
      ),

      const SizedBox(height: 12),

      const ListTile(
        leading: Icon(Icons.card_giftcard),
        title: Text('Gifts received'),
        subtitle: Text('View your gift collection'),
      ),

      const ListTile(
        leading: Icon(Icons.auto_awesome),
        title: Text('Profile effects'),
        subtitle: Text('Unlock special profile animations'),
      ),

      const ListTile(
        leading: Icon(Icons.edit),
        title: Text('Edit profile'),
      ),

      const ListTile(
        leading: Icon(Icons.people),
        title: Text('Friends'),
      ),

      const ListTile(
        leading: Icon(Icons.settings),
        title: Text('Settings'),
      ),

      const ListTile(
        leading: Icon(Icons.shield),
        title: Text('Safety & privacy'),
      ),
    ],
  );
}

class RoomCard extends StatelessWidget {
  final String name, topic;
  final int members;
  final Color color;
  const RoomCard({super.key, required this.name, required this.topic, required this.members, required this.color});
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: ListTile(
      contentPadding: const EdgeInsets.all(12),
      leading: CircleAvatar(backgroundColor: color, child: const Icon(Icons.mic, color: Colors.deepPurple)),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$topic\n🎙 $members online • 12 seats'),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomDetailPage(roomName: name))),
    ),
  );
}

class RoomDetailPage extends StatefulWidget {
  final String roomName;
  const RoomDetailPage({super.key, required this.roomName});
  @override
  State<RoomDetailPage> createState() => _RoomDetailPageState();
}
class _RoomDetailPageState extends State<RoomDetailPage> {
  bool muted = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.roomName)),
    body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
      const Text('Voice room preview', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 18),
      const Wrap(spacing: 18, runSpacing: 18, children: [
        CircleAvatar(radius: 34, child: Icon(Icons.person)),
        CircleAvatar(radius: 34, child: Icon(Icons.person)),
        CircleAvatar(radius: 34, child: Icon(Icons.person)),
        CircleAvatar(radius: 34, child: Icon(Icons.person)),
      ]),
      const Spacer(),
      const Text('Audio is not connected in this starter build. LiveKit integration is the next step.'),
      const SizedBox(height: 18),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        IconButton.filled(onPressed: () => setState(() => muted = !muted),
          icon: Icon(muted ? Icons.mic_off : Icons.mic), tooltip: 'Toggle mic'),
        IconButton.filledTonal(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline)),
        IconButton.filledTonal(onPressed: () {}, icon: const Icon(Icons.card_giftcard)),
        IconButton.filled(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.call_end)),
      ]),
    ])),
  );
}

class GameTile extends StatelessWidget {
  final IconData icon;
  final String title;
  const GameTile({super.key, required this.icon, required this.title});
  @override
  Widget build(BuildContext context) => SizedBox(width: 145, child: Card(
    child: Padding(padding: const EdgeInsets.all(18), child: Column(children: [
      Icon(icon, size: 36, color: const Color(0xFF7C4DFF)),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    ])),
  ));
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(text, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
  );
}

class CreateRoomDialog extends StatefulWidget {
  const CreateRoomDialog({super.key});
  @override
  State<CreateRoomDialog> createState() => _CreateRoomDialogState();
}
class _CreateRoomDialogState extends State<CreateRoomDialog> {
  final controller = TextEditingController();
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create voice room'),
    content: TextField(controller: controller, decoration: const InputDecoration(labelText: 'Room name')),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      FilledButton(onPressed: () {
        if (controller.text.trim().isNotEmpty) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Room "${controller.text.trim()}" created in demo UI')));
        }
      }, child: const Text('Create')),
    ],
  );
}


class FamilyPage extends StatefulWidget {
  const FamilyPage({super.key});

  @override
  State<FamilyPage> createState() => _FamilyPageState();
}

class _FamilyPageState extends State<FamilyPage> {
  int gold = 100;
  int activity = 2450;

  final members = [
    ['👑', 'VibeLeader', 'Family Leader'],
    ['💎', 'StarPlayer', 'Vice Leader'],
    ['🎮', 'GameMaster', 'Member'],
    ['🌸', 'SweetSoul', 'Member'],
    ['🔥', 'ProPlayer', 'Member'],
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('PlayVibe Family'),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () => showDialog(
            context: context,
            builder: (_) => const AlertDialog(
              title: Text('Family Settings'),
              content: Text('Demo family management settings'),
            ),
          ),
        ),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF673AB7), Color(0xFFEC407A)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('👑  FAMILY LEVEL 5',
                style: TextStyle(color: Colors.white70)),
              SizedBox(height: 10),
              Text('Dream Team',
                style: TextStyle(color: Colors.white,
                  fontSize: 27, fontWeight: FontWeight.bold)),
              Text('ID: 825190  •  25 Members',
                style: TextStyle(color: Colors.white)),
              SizedBox(height: 18),
              LinearProgressIndicator(value: 0.65,
                backgroundColor: Colors.white30,
                color: Colors.amber),
              SizedBox(height: 8),
              Text('2450 / 3800 Activity Points',
                style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.amber,
              child: Icon(Icons.savings, color: Colors.white)),
            title: const Text('Family Fund',
              style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$gold Coins  •  Demo balance'),
            trailing: FilledButton(
              onPressed: () => showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Donate Coins'),
                  content: const Text('Donate 10 Coins to Family Fund?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel')),
                    FilledButton(
                      onPressed: () {
                        Navigator.pop(context);
                        setState(() {
                          if (gold >= 10) {
                            gold -= 10;
                            activity += 10;
                          }
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Demo donation completed')));
                      },
                      child: const Text('Donate')),
                  ],
                ),
              ),
              child: const Text('Donate'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const SectionTitle('Weekly Family Rewards'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                _reward('🎁', '100 Points'),
                _reward('💎', '200 Points'),
                _reward('👑', '500 Points'),
                _reward('🌟', '1000 Points'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const SectionTitle('Family Tasks'),
        _task(Icons.login, 'Daily Login', 'Login to PlayVibe', 'Claim'),
        _task(Icons.mic, 'Voice Room', 'Spend 30 minutes chatting', 'Go'),
        _task(Icons.favorite, 'Help Family', 'Donate 10 Gold', 'Done'),
        _task(Icons.sports_esports, 'Play Together', 'Play a party game', 'Go'),
        const SizedBox(height: 16),
        const SectionTitle('Family Members'),
        ...members.map((m) => Card(
          child: ListTile(
            leading: CircleAvatar(child: Text(m[0])),
            title: Text(m[1]),
            subtitle: Text(m[2]),
            trailing: const Icon(Icons.chevron_right),
          ),
        )),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.casino, color: Colors.purple),
            title: const Text('Family Gacha'),
            subtitle: const Text('Explore family lucky rewards'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => showDialog(
              context: context,
              builder: (_) => const AlertDialog(
                title: Text('Family Gacha 🎰'),
                content: Text('Family reward draw preview.'),
              ),
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.campaign),
            title: const Text('Family Announcement'),
            subtitle: const Text('Welcome to our PlayVibe family!'),
          ),
        ),
      ],
    ),
  );

  Widget _reward(String emoji, String label) => Container(
    width: 125,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFF3E9FF),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(children: [
      Text(emoji, style: const TextStyle(fontSize: 32)),
      const SizedBox(height: 8),
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    ]),
  );

  Widget _task(IconData icon, String title, String subtitle, String button) =>
    Card(child: ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: TextButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title demo task'))),
        child: Text(button),
      ),
    ));
}

