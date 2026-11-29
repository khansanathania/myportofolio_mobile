import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/screens/achievement_detail_screen.dart';

// Halaman untuk menampilkan daftar achievement dari backend Django.
class AchievementListScreen extends StatefulWidget {
  const AchievementListScreen({super.key});

  @override
  State<AchievementListScreen> createState() => _AchievementListScreenState();
}

class _AchievementListScreenState extends State<AchievementListScreen> {
  // Menyimpan Future yang berisi daftar achievement dari API.
  late Future<List<Achievement>> _achievementsFuture;

  // Mengambil data achievement saat halaman pertama kali dibuka.
  @override
  void initState() {
    super.initState();
    _achievementsFuture = context.read<ApiClient>().getAchievements();
  }

  // Memuat ulang daftar achievement ketika pengguna melakukan refresh.
  Future<void> _refresh() async {
    final future = context.read<ApiClient>().getAchievements();

    setState(() {
      _achievementsFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // Error ditampilkan melalui FutureBuilder.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Achievement'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Menampilkan halaman berdasarkan kondisi pengambilan data.
      body: FutureBuilder<List<Achievement>>(
        future: _achievementsFuture,
        builder: (context, snapshot) {
          // Menampilkan loading ketika data sedang diambil.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Menampilkan pesan error dan tombol Retry jika gagal.
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Failed to load achievements: ${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refresh,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Mengambil data dari snapshot atau menggunakan list kosong.
          final achievements = snapshot.data ?? [];

          // Memungkinkan pengguna memperbarui data dengan menarik layar.
          return RefreshIndicator(
            onRefresh: _refresh,

            // Menampilkan pesan jika belum ada achievement.
            child: achievements.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 150),
                      Center(child: Text('No achievements found')),
                    ],
                  )
                // Menampilkan seluruh achievement dalam bentuk daftar.
                : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(8),
                    itemCount: achievements.length,
                    itemBuilder: (context, index) {
                      final achievement = achievements[index];

                      // Menampilkan informasi singkat setiap achievement.
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.emoji_events,
                            color: Colors.orange,
                          ),
                          title: Text(achievement.title),
                          subtitle: Text(
                            '${achievement.issuer}\n'
                            '${achievement.issuedAt}',
                          ),
                          trailing: const Icon(Icons.chevron_right),

                          // Membuka halaman detail achievement yang dipilih.
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) => AchievementDetailScreen(
                                  achievement: achievement,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
