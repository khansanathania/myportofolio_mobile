import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/achievement.dart';

// Menampilkan detail dari achievement yang dipilih.
class AchievementDetailScreen extends StatelessWidget {
  const AchievementDetailScreen({required this.achievement, super.key});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Achievement'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              achievement.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Informasi achievement.
            Text('ID: ${achievement.id ?? "-"}'),
            Text('Penerbit: ${achievement.issuer}'),
            Text('Tanggal: ${achievement.issuedAt}'),
            Text('Jumlah star: ${achievement.starCount}'),
            Text('Sudah di-star: ${achievement.isStarred ? "Ya" : "Belum"}'),
            Text(
              'Di-star oleh: ${achievement.starredByNames.isEmpty ? "-" : achievement.starredByNames}',
            ),

            const SizedBox(height: 16),

            const Text(
              'Deskripsi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(achievement.description),

            const SizedBox(height: 16),

            const Text(
              'Tautan Kredensial',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              achievement.credentialUrl.isEmpty
                  ? '-'
                  : achievement.credentialUrl,
            ),
          ],
        ),
      ),
    );
  }
}
