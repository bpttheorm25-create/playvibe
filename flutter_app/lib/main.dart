import 'package:flutter/material.dart';

void main() => runApp(const PlayVibeApp());

const purple = Color(0xFF8254E8);
const pink = Color(0xFFFF65A7);
const navy = Color(0xFF19162D);
const gold = Color(0xFFFFC94A);
const bg = Color(0xFFF6F3FC);

class PlayVibeApp extends StatelessWidget {
  const PlayVibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlayVibe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
        useMaterial3: true,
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

  final pages = const [
    GamesPage(),
    RoomsPage(),
    MomentsPage(),
    FamilyPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[tab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: purple,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => tab = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_esports),
            label: 'WePlay',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic),
            label: 'Voice Room',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dynamic_feed),
            label: 'Moments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Family',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Me',
          ),
        ],
      ),
    );
  }
}

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final games = [
      ['🕵️', "Who's the Spy", 'Social deduction'],
      ['🎱', 'Bingo', 'Lucky numbers'],
      ['🎨', 'Guess My Drawing', 'Draw & guess'],
      ['🎲', 'OMC', 'Lucky game'],
      ['🀄', 'Jackaroo', 'Play together'],
      ['🎤', 'Voice Party', 'Chat & sing'],
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFE7D9FF),
                child: Icon(Icons.person, color: purple),
              ),
              const SizedBox(width: 10),
              const Text(
                'PlayVibe',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Icon(Icons.monetization_on, color: gold),
              const Text(' 0 Gold'),
              IconButton(
                onPressed: () => openShop(context),
                icon: const Icon(Icons.add_circle, color: pink),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Shortcut(Icons.emoji_events, 'Ranking'),
              Shortcut(Icons.task_alt, 'Tasks'),
              Shortcut(Icons.people, 'Friends'),
              Shortcut(Icons.card_giftcard, 'Events'),
            ],
          ),
          const SizedBox(height: 22),
          const Text('Recently Played',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            height: 90,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB99AFF), Color(0xFFFFA6CF)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text('🎮  Play with your friends',
                  style: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          ),
          const SizedBox(height: 22),
          const Text('Popular Games',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: games.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.22,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, i) {
              final g = games[i];
              return InkWell(
                onTap: () => showMessage(context, '${g[1]} selected'),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: i.isEven
                          ? const [Color(0xFFE6D8FF), Color(0xFFF8DDF0)]
                          : const [Color(0xFFFFE3C9), Color(0xFFFFD5E4)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(g[0], style: const TextStyle(fontSize: 42)),
                      const SizedBox(height: 8),
                      Text(g[1],
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      Text(g[2], style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class Shortcut extends StatelessWidget {
  final IconData icon;
  final String title;

  const Shortcut(this.icon, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFE9DFFF),
          child: Icon(icon, color: purple),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Voice Rooms'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: gold),
            onPressed: () => showMessage(context, 'Room creation setup'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6034A9), Color(0xFF251A4C)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Text('✨  VIP VOICE PARTY  ✨',
                    style: TextStyle(color: gold, fontSize: 18)),
                SizedBox(height: 12),
                Text('Sing • Chat • Make Friends',
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          roomCard(context, '🌸', 'Sweet Friends Room', 'ID: 100128',
              '8 people online'),
          roomCard(context, '🎵', 'Music & Chill', 'ID: 100246',
              '12 people online'),
          roomCard(context, '💜', 'BFF Auction Room', 'ID: 100352',
              '5 people online'),
        ],
      ),
    );
  }

  Widget roomCard(BuildContext context, String emoji, String title,
      String id, String online) {
    return Card(
      color: const Color(0xFF30264C),
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: purple,
          child: Text(emoji, style: const TextStyle(fontSize: 22)),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text('$id • $online',
            style: const TextStyle(color: Colors.white70)),
        trailing: const Icon(Icons.arrow_forward_ios,
            color: gold, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RoomScreen()),
        ),
      ),
    );
  }
}

class RoomScreen extends StatelessWidget {
  const RoomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('Voice Room 100128'),
        actions: const [
          Icon(Icons.favorite, color: pink),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('💜  Sweet Friends • 12 online',
                style: TextStyle(color: Colors.white)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 8,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 20,
                crossAxisSpacing: 12,
              ),
              itemBuilder: (context, i) => Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: gold, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 31,
                      backgroundColor: const Color(0xFF49376C),
                      child: i == 0
                          ? const Icon(Icons.person, color: Colors.white)
                          : const Icon(Icons.add, color: gold),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(i == 0 ? 'Host' : 'Seat ${i + 1}',
                      style: const TextStyle(color: Colors.white, fontSize: 11)),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xFF251D3D),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                roomButton(context, Icons.mic, 'Mic'),
                roomButton(context, Icons.chat, 'Chat'),
                roomButton(context, Icons.card_giftcard, 'Gift'),
                roomButton(context, Icons.gavel, 'Auction'),
                roomButton(context, Icons.more_horiz, 'More'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget roomButton(BuildContext context, IconData icon, String text) {
    return InkWell(
      onTap: () {
        if (text == 'Gift') {
          showGiftPanel(context);
        } else {
          showMessage(context, '$text setup');
        }
      },
      child: Column(
        children: [
          Icon(icon, color: gold),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 11)),
        ],
      ),
    );
  }
}

class MomentsPage extends StatelessWidget {
  const MomentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Text('Moments',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(
                onPressed: () => showMessage(context, 'Create post setup'),
                icon: const Icon(Icons.add_circle, color: pink),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Discover • Following • Nearby'),
          momentCard('🌷', 'Luna', 'Enjoying the day ✨'),
          momentCard('🎀', 'Mia', 'New friends, new memories 💕'),
          momentCard('🌈', 'Star', 'Keep smiling!'),
        ],
      ),
    );
  }

  Widget momentCard(String emoji, String name, String post) {
    return Card(
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Text(emoji)),
                const SizedBox(width: 10),
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            Text(post, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.favorite_border, color: pink),
                SizedBox(width: 6),
                Text('Like'),
                SizedBox(width: 25),
                Icon(Icons.chat_bubble_outline),
                SizedBox(width: 6),
                Text('Comment'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Family',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9D70EE), Color(0xFF52329B)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Text('👑', style: TextStyle(fontSize: 42)),
                Text('PlayVibe Family',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text('Family ID: 100001',
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          familyTile(context, Icons.account_balance_wallet, 'Family Fund'),
          familyTile(context, Icons.task_alt, 'Family Tasks'),
          familyTile(context, Icons.people, 'Members'),
          familyTile(context, Icons.emoji_events, 'Family Ranking'),
          familyTile(context, Icons.casino, 'Family Gacha'),
          familyTile(context, Icons.campaign, 'Announcement'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => showMessage(context, 'Family creation setup'),
            child: const Text('Create Family • 1,430 Coins'),
          ),
        ],
      ),
    );
  }

  Widget familyTile(BuildContext context, IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => showMessage(context, '$title setup'),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Align(
            alignment: Alignment.centerRight,
            child: Icon(Icons.settings, color: purple),
          ),
          const SizedBox(height: 15),
          const Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFE1D0FF),
              child: Icon(Icons.person, size: 55, color: purple),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('PlayVibe User',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          ),
          const Center(child: Text('ID: 10000001  •  Level 1')),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              ProfileStat('0', 'Following'),
              ProfileStat('0', 'Followers'),
              ProfileStat('0', 'Moments'),
            ],
          ),
          const SizedBox(height: 24),
          profileTile(context, Icons.card_giftcard, 'Gift Wall'),
          profileTile(context, Icons.favorite, 'BFF & Relationships'),
          profileTile(context, Icons.shield, 'Guard'),
          profileTile(context, Icons.workspace_premium, 'VIP'),
          profileTile(context, Icons.monetization_on, 'Gold Shop'),
          profileTile(context, Icons.history, 'Statistics'),
          profileTile(context, Icons.edit, 'Edit Profile'),
        ],
      ),
    );
  }

  Widget profileTile(BuildContext context, IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: purple),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          if (title == 'Gold Shop') {
            openShop(context);
          } else {
            showMessage(context, '$title setup');
          }
        },
      ),
    );
  }
}

class ProfileStat extends StatelessWidget {
  final String count;
  final String title;

  const ProfileStat(this.count, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(title, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}

void openShop(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const GoldShop()),
  );
}

class GoldShop extends StatelessWidget {
  const GoldShop({super.key});

  @override
  Widget build(BuildContext context) {
    final packages = [
      ['300 Gold', '₹49'],
      ['600 Gold', '₹99'],
      ['1,800 Gold', '₹299'],
      ['3,000 Gold', '₹499'],
      ['10,000 Gold', '₹1,299'],
      ['50,000 Gold', '₹5,999'],
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Gold Shop'),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD36D), Color(0xFFFFA849)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Text('✨ WEEKLY & MONTHLY CARD ✨',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text('Exclusive rewards and Gold bonuses'),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const Text('Recharge Gold',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: packages.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.35,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, i) {
              return InkWell(
                onTap: () => showMessage(
                    context, 'Payment integration required for ${packages[i][0]}'),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF5E3),
                    border: Border.all(color: gold),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.monetization_on,
                          color: gold, size: 35),
                      Text(packages[i][0],
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(packages[i][1],
                          style: const TextStyle(
                              color: purple, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const Text('50,000 Gold package includes Gift Broadcast promotion.'),
          const SizedBox(height: 12),
          const Text(
            'Recharge confirmation • Customer service • Spend responsibly',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

void showGiftPanel(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const GiftPanel(),
  );
}

class GiftPanel extends StatefulWidget {
  const GiftPanel({super.key});

  @override
  State<GiftPanel> createState() => _GiftPanelState();
}

class _GiftPanelState extends State<GiftPanel> {
  int category = 0;
  int quantity = 1;
  int selected = 0;

  final tabs = ['Package', 'Gift', 'Special', 'VIP'];

  final gifts = [
    ['🌹', 'Rose', '10'],
    ['💖', 'Love', '100'],
    ['🎂', 'Cake', '300'],
    ['🧸', 'Teddy', '500'],
    ['💎', 'Diamond', '1000'],
    ['👑', 'Crown', '2000'],
    ['🚀', 'Rocket', '5000'],
    ['🏰', 'Castle', '10000'],
    ['🦋', 'Butterfly', '50'],
    ['🎁', 'Mystery Box', '200'],
    ['🌈', 'Rainbow', '800'],
    ['✨', 'Magic', '1500'],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * .72,
      decoration: const BoxDecoration(
        color: Color(0xFF17152B),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
                color: Colors.white30, borderRadius: BorderRadius.circular(5)),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: purple,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                SizedBox(width: 10),
                Text('Send Gift to Friend',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                Spacer(),
                Icon(Icons.close, color: Colors.white70),
              ],
            ),
          ),
          Row(
            children: List.generate(tabs.length, (i) {
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => category = i),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: category == i ? purple : Colors.transparent,
                    ),
                    child: Center(
                      child: Text(tabs[i],
                          style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              );
            }),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: gifts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: .82,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, i) {
                final gift = gifts[(i + category * 3) % gifts.length];
                return InkWell(
                  onTap: () => setState(() => selected = i),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selected == i
                          ? const Color(0xFF4B356E)
                          : const Color(0xFF25213B),
                      border: Border.all(
                        color: selected == i ? pink : Colors.white10,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(gift[0], style: const TextStyle(fontSize: 32)),
                        Text(gift[1],
                            style: const TextStyle(
                                color: Colors.white, fontSize: 11)),
                        const SizedBox(height: 4),
                        Text('🪙 ${gift[2]}',
                            style: const TextStyle(
                                color: gold, fontSize: 10)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const Icon(Icons.monetization_on, color: gold),
                const Text(' 0 Gold',
                    style: TextStyle(color: Colors.white)),
                TextButton(
                  onPressed: () => openShop(context),
                  child: const Text('+ Recharge',
                      style: TextStyle(color: pink)),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => setState(
                      () => quantity = quantity > 1 ? quantity - 1 : 1),
                  icon: const Icon(Icons.remove_circle, color: pink),
                ),
                Text('$quantity',
                    style: const TextStyle(color: Colors.white)),
                IconButton(
                  onPressed: () => setState(() => quantity++),
                  icon: const Icon(Icons.add_circle, color: pink),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: pink),
                  onPressed: () =>
                      showMessage(context, 'Gift sending backend required'),
                  child: const Text('Send'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

class BFFScreen extends StatelessWidget {
  const BFFScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),
      appBar: AppBar(
        title: const Text('Best Friends Forever'),
        backgroundColor: const Color(0xFF8254E8),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9E76F7), Color(0xFFFF8FC8)],
              ),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Column(
              children: [
                Text('💜', style: TextStyle(fontSize: 60)),
                Text(
                  'BFF Relationship',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Friendship • Memories • Forever',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Relationship Types',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          relationshipTile(context, '💕', 'Besties'),
          relationshipTile(context, '👦', 'Bro'),
          relationshipTile(context, '👧', 'Sis'),
          relationshipTile(context, '🤝', 'Confidant'),
          relationshipTile(context, '🌟', 'Apprentice'),
          relationshipTile(context, '🧑‍🤝‍🧑', 'Sibling'),
          const SizedBox(height: 20),
          const Text(
            'BFF Requirements',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text('• Gift 4,000 Gold through the BFF Auction Room.'),
          const Text('• Or reach 1,000 Guard Charms and use a BFF token.'),
          const Text('• Both friends approve the direct token request.'),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => showMessage(
              context,
              'BFF relationship backend integration required',
            ),
            child: const Text('Send BFF Request'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const BFFCertificate(),
              ),
            ),
            child: const Text('View BFF Certificate'),
          ),
        ],
      ),
    );
  }

  Widget relationshipTile(
    BuildContext context,
    String emoji,
    String title,
  ) {
    return Card(
      child: ListTile(
        leading: Text(emoji, style: const TextStyle(fontSize: 28)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => showMessage(context, '$title selected'),
      ),
    );
  }
}

class BFFCertificate extends StatelessWidget {
  const BFFCertificate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF281746),
      appBar: AppBar(
        backgroundColor: const Color(0xFF281746),
        foregroundColor: Colors.white,
        title: const Text('BFF Certificate'),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD9EF), Color(0xFFE3D4FF)],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFFFC94A), width: 4),
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('🌸 💜 🌸', style: TextStyle(fontSize: 36)),
              SizedBox(height: 15),
              Text(
                'CERTIFICATE OF BFF',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7543B5),
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Congratulations!',
                style: TextStyle(fontSize: 22),
              ),
              Text(
                'You have created a special friendship.',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        child: Icon(Icons.person, size: 35),
                      ),
                      Text('Friend 1'),
                    ],
                  ),
                  Text('💞', style: TextStyle(fontSize: 35)),
                  Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        child: Icon(Icons.person, size: 35),
                      ),
                      Text('Friend 2'),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 25),
              Text('BFF Level 1'),
              Text('PlayVibe • Friendship Forever'),
              SizedBox(height: 20),
              Text('🌷 ✨ 🌷', style: TextStyle(fontSize: 30)),
            ],
          ),
        ),
      ),
    );
  }
}

class FamilyGachaScreen extends StatefulWidget {
  const FamilyGachaScreen({super.key});

  @override
  State<FamilyGachaScreen> createState() => _FamilyGachaScreenState();
}

class _FamilyGachaScreenState extends State<FamilyGachaScreen> {
  int familyFund = 5000;
  int gachaCards = 10;
  bool dailyFreeUsed = false;
  String reward = 'Tap Roll to reveal your reward';

  final rewards = [
    '100 Gold',
    '500 Gold',
    '1,000 Gold',
    'Family Coins',
    'Premium Gift Chest',
    'Exclusive Avatar Frame',
    'Entrance Effect',
    'Special Chat Bubble',
    'Limited Title',
    'Moments Decoration',
  ];

  void roll(int count) {
    setState(() {
      if (count == 1 && !dailyFreeUsed) {
        dailyFreeUsed = true;
      } else {
        if (gachaCards < count) {
          showMessage(context, 'Not enough Gacha Cards');
          return;
        }
        gachaCards -= count;
      }

      reward = rewards[
          DateTime.now().millisecondsSinceEpoch % rewards.length];
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('🎉 Gacha Reward'),
        content: Text(reward,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Collect'),
          ),
        ],
      ),
    );
  }

  void donate(int amount) {
    setState(() {
      familyFund += amount;
    });
    showMessage(context, '$amount Gold added to Family Fund');
  }

  void chargeDailyFee() {
    setState(() {
      if (familyFund >= 1000) {
        familyFund -= 1000;
        showMessage(context, 'Daily Gacha service fee deducted');
      } else {
        showMessage(context, 'Family Fund needs 1,000 Gold');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),
      appBar: AppBar(
        title: const Text('Family Gacha'),
        backgroundColor: purple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9C73F5), Color(0xFF542B9B)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                const Text('🎰',
                    style: TextStyle(fontSize: 65)),
                const Text(
                  'LUCKY FAMILY GACHA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Family Fund: $familyFund Gold',
                  style: const TextStyle(
                    color: gold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  'Gacha Cards: $gachaCards',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Daily Service Fee: 1,000 Gold',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Text(
            'The fee is deducted only when the Family Fund has enough Gold.',
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: chargeDailyFee,
            child: const Text('Deduct Daily Fee'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Donate to Family Fund',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            children: [100, 500, 5000].map((amount) {
              return ElevatedButton(
                onPressed: () => donate(amount),
                child: Text('$amount Gold'),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text(
            'Gacha Rewards',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: rewards.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFE5D7FF),
                      Color(0xFFFFE0F0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🎁',
                        style: TextStyle(fontSize: 30)),
                    Text(
                      rewards[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: dailyFreeUsed ? null : () => roll(1),
            child: const Text('Daily Free Roll'),
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () => roll(1),
                  child: const Text('Roll ×1'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => roll(10),
                  child: const Text('Roll ×10'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            reward,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              color: purple,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
