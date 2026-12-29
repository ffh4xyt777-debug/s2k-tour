import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/api_client.dart';
import 'welcome_notice.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? user;
  Map<String, dynamic>? counts;
  String bannerUrl = "";
  String tgLink = "";
  int unread = 0;
  bool loading = true;
  int _navIndex = 2;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      final res = await ApiClient.get("dashboard.php?user_id=${ApiClient.userId}");
      if (res['status'] == 'success') {
        user = res['user'];
        counts = res['match_counts'];
        bannerUrl = res['banner_url'] ?? '';
        tgLink = res['telegram_link'] ?? '';
        unread = res['unread_notifications'] ?? 0;
        if (res['welcome_notice'] != null) {
          AppTheme.applyWelcome(res['welcome_notice']);
        }
      }
    } catch (_) {}
    if (mounted) {
      setState(() => loading = false);
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          showDialog(context: context, builder: (_) => const WelcomeNotice());
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppTheme.card,
                      backgroundImage: (user?['avatar_url'] ?? '').isNotEmpty
                          ? NetworkImage(user!['avatar_url'])
                          : null,
                      child: (user?['avatar_url'] ?? '').isEmpty
                          ? Icon(Icons.person, color: AppTheme.primary)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("WELCOME BACK,",
                            style: TextStyle(fontSize: 10, color: Colors.white54)),
                        Text(user?['username'] ?? '',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("CM ID: ${user?['cm_id'] ?? ''}",
                            style: TextStyle(fontSize: 11, color: AppTheme.primary)),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Stack(
                      children: [
                        const Icon(Icons.notifications, size: 26, color: Colors.white70),
                        if (unread > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(
                                  color: Colors.red, shape: BoxShape.circle),
                              child: Text("$unread",
                                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.primary),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.account_balance_wallet, size: 16, color: AppTheme.primary),
                          const SizedBox(width: 6),
                          Text("৳ ${user?['balance'] ?? '0'}",
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.primary.withOpacity(0.5)),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1F1F1F), Color(0xFF3A2208)],
                ),
                image: bannerUrl.isNotEmpty
                    ? DecorationImage(image: NetworkImage(bannerUrl), fit: BoxFit.cover)
                    : null,
              ),
              padding: const EdgeInsets.all(20),
              child: bannerUrl.isEmpty
                  ? Row(
                      children: [
                        const Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Join Our", style: TextStyle(fontSize: 16)),
                              Text("Telegram community",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primary)),
                            ],
                          ),
                        ),
                        Icon(Icons.telegram, size: 60, color: Colors.lightBlueAccent),
                      ],
                    )
                  : null,
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Container(width: 4, height: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                const Text("BR MATCH",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _categoryCard("BR SOLO", "${counts?['SOLO'] ?? 0} Matches Live")),
                const SizedBox(width: 12),
                Expanded(child: _categoryCard("BR DUO", "${counts?['DUO'] ?? 0} Matches Live")),
              ],
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Container(width: 4, height: 18, color: AppTheme.primary),
                const SizedBox(width: 8),
                const Text("SQUAD MATCHES",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            _categoryCard("BR E-SPORTS PRO LEAGUE", "${counts?['SQUAD'] ?? 0} Matches Live"),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
        backgroundColor: AppTheme.card,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Store"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Results"),
          BottomNavigationBarItem(icon: Icon(Icons.sports_esports), label: "Play"),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "My Matches"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _categoryCard(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.primary.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Icon(Icons.military_tech, size: 38, color: AppTheme.primary),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.greenAccent, fontSize: 12)),
        ],
      ),
    );
  }
}