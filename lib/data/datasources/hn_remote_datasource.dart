import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/http_constants.dart';
import '../../core/network/hn_api_endpoints.dart';
import '../../core/network/hn_api_exception.dart';
import '../dtos/hn_item_dto.dart';

class HnRemoteDataSource {
  HnRemoteDataSource({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<HnItemDto> fetchItem(int id) async {
    final uri = HnApiEndpoints.item(id);
    final response = await _client.get(uri);
    if (response.statusCode != HttpConstants.ok) {
      throw HnApiException(
        statusCode: response.statusCode,
        message: 'Failed to load item $id',
      );
    }
    final map = json.decode(response.body) as Map<String, dynamic>;
    return HnItemDto.fromJson(map);
  }

  Future<Map<String, dynamic>> searchStories(String query, int page) async {
    final uri = Uri(
      scheme: 'https',
      host: 'hn.algolia.com',
      path: '/api/v1/search',
      queryParameters: {
        'query': query,
        'page': '$page',
      },
    );

    final response = await _client.get(uri);

    if (response.statusCode != HttpConstants.ok) {
      throw HnApiException(
        statusCode: response.statusCode,
        message: 'Failed to search "$query"',
      );
    }

    return json.decode(response.body) as Map<String, dynamic>;
  }

  void close() => _client.close();
}
