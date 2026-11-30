import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/post.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  group('ApiClient Posts', () {
    test('fetchPosts returns decoded list of posts', () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/posts/');
        expect(request.headers['Authorization'], isNull);

        return http.Response(
          jsonEncode([
            {
              'id': '123e4567-e89b-12d3-a456-426614174000',
              'title': 'First Post',
              'image_url': null,
              'content': 'Hello world',
              'category': 'general',
              'star_count': 2,
              'is_starred': false,
              'starred_by_names': 'alice, bob',
            },
          ]),
          200,
        );
      });

      final apiClient = ApiClient(
        client: mockClient,
        baseUrl: 'http://localhost:8000',
      );
      final posts = await apiClient.fetchPosts();

      expect(posts, hasLength(1));
      expect(posts.first.title, 'First Post');
      expect(posts.first.category, 'general');
      expect(posts.first.starCount, 2);
    });

    test('createPost sends Authorization header and returns Post', () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/api/v1/posts/');
        expect(request.headers['Authorization'], 'Token test-token');

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body.containsKey('id'), isFalse);
        expect(body['title'], 'New Post');
        expect(body['category'], 'technology');

        return http.Response(
          jsonEncode({
            'id': '123e4567-e89b-12d3-a456-426614174001',
            'title': 'New Post',
            'image_url': null,
            'content': 'Dart and Flutter',
            'category': 'technology',
            'star_count': 0,
            'is_starred': false,
            'starred_by_names': '',
          }),
          201,
        );
      });

      final apiClient = ApiClient(
        client: mockClient,
        baseUrl: 'http://localhost:8000',
      );
      final created = await apiClient.createPost(
        const Post(
          title: 'New Post',
          content: 'Dart and Flutter',
          category: 'technology',
        ),
        token: 'test-token',
      );

      expect(created.id, '123e4567-e89b-12d3-a456-426614174001');
      expect(created.title, 'New Post');
    });

    test('createPost throws ApiException(401) on invalid token', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"detail":"Invalid token."}', 401);
      });

      final apiClient = ApiClient(
        client: mockClient,
        baseUrl: 'http://localhost:8000',
      );

      expect(
        () => apiClient.createPost(
          const Post(title: 'Test', content: 'Body', category: 'general'),
          token: 'expired-token',
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );
    });
  });
}
