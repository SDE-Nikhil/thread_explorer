import 'dart:convert';

import 'package:http/http.dart' as http;

import '../dtos/hn_item_dto.dart';

class HnRemoteDataSource {
  HnRemoteDataSource({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  /// Must include a trailing path segment; [Uri.resolve] on `.../items` would
  /// replace `items` with the id and yield `.../v1/{id}` → 404.
  static Uri _itemUri(int id) =>
      Uri.parse('https://hn.algolia.com/api/v1/items/$id');

  Future<HnItemDto> fetchItem(int id) async {
    final uri = _itemUri(id);
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw HnApiException(
        statusCode: response.statusCode,
        message: 'Failed to load item $id',
      );
    }
    final map = json.decode(response.body) as Map<String, dynamic>;
    return HnItemDto.fromJson(map);
  }

  void close() => _client.close();
}

class HnApiException implements Exception {
  HnApiException({required this.statusCode, required this.message});

  final int statusCode;
  final String message;

  @override
  String toString() => 'HnApiException($statusCode): $message';
}
