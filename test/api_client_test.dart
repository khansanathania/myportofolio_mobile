import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/achievement.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  // Contoh respons JSON dari backend Django.
  final achievementJson = {
    'id': 1,
    'title': 'Web Development Competition',
    'description': 'Mengikuti kompetisi pengembangan website.',
    'issuer': 'Fasilkom UI',
    'issued_at': '2026-11-25',
    'credential_url': '',
    'star_count': 0,
    'is_starred': false,
    'starred_by_names': '',
  };

  // Contoh achievement yang akan dikirim ke backend.
  const achievement = Achievement(
    title: 'Web Development Competition',
    description: 'Mengikuti kompetisi pengembangan website.',
    issuer: 'Fasilkom UI',
    issuedAt: '2026-11-25',
  );

  group('Achievement API Client', () {
    // Menguji GET achievement tanpa autentikasi.
    test('GET achievements without token', () async {
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/achievements/');
        expect(request.headers['Authorization'], isNull);

        return http.Response(jsonEncode([achievementJson]), 200);
      });

      final apiClient = ApiClient(client: client);
      final achievements = await apiClient.getAchievements();

      expect(achievements.length, 1);
      expect(achievements.first.id, 1);
      expect(achievements.first.title, 'Web Development Competition');
      expect(achievements.first.issuer, 'Fasilkom UI');
      expect(achievements.first.issuedAt, '2026-11-25');
    });

    // Menguji POST achievement dengan Token Authentication.
    test('POST achievement with token', () async {
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/api/v1/achievements/');
        expect(request.headers['Authorization'], 'Token test-token');

        final body = jsonDecode(request.body) as Map<String, dynamic>;

        expect(body['title'], achievement.title);
        expect(body['issuer'], achievement.issuer);
        expect(body['issued_at'], '2026-11-25');

        // Field yang dibuat server tidak boleh dikirim saat POST.
        expect(body.containsKey('id'), isFalse);
        expect(body.containsKey('star_count'), isFalse);
        expect(body.containsKey('is_starred'), isFalse);
        expect(body.containsKey('starred_by_names'), isFalse);

        return http.Response(jsonEncode(achievementJson), 201);
      });

      final apiClient = ApiClient(client: client);

      final created = await apiClient.createAchievement(
        achievement,
        token: 'test-token',
      );

      expect(created.id, 1);
      expect(created.title, achievement.title);
    });

    // Menguji respons ketika token tidak valid.
    test('POST achievement throws ApiException on 401', () async {
      final client = MockClient((request) async {
        return http.Response('{"detail": "Invalid token."}', 401);
      });

      final apiClient = ApiClient(client: client);

      await expectLater(
        apiClient.createAchievement(achievement, token: 'invalid-token'),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            401,
          ),
        ),
      );
    });

    // Menguji kondisi ketika database tidak memiliki achievement.
    test('GET achievements returns empty list', () async {
      final client = MockClient((request) async {
        return http.Response('[]', 200);
      });

      final apiClient = ApiClient(client: client);
      final achievements = await apiClient.getAchievements();

      expect(achievements, isEmpty);
    });

    // Menguji penanganan error ketika server bermasalah.
    test('GET achievements throws ApiException on 500', () async {
      final client = MockClient((request) async {
        return http.Response('Internal Server Error', 500);
      });

      final apiClient = ApiClient(client: client);

      await expectLater(
        apiClient.getAchievements(),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            500,
          ),
        ),
      );
    });
  });
}
