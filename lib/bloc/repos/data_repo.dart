import 'dart:convert';

import 'package:powasys_frontend/bloc/providers/http_data_provider.dart';
import 'package:powasys_frontend/constants.dart';

class DataRepo {
  final _httpDataProvider = HttpDataProvider();

  Map<String, String> get _headers => {
    if (apiBearerToken.isNotEmpty) 'Authorization': 'Bearer $apiBearerToken',
  };

  Future<dynamic> getPowas() async =>
      getJson(Uri.parse('$apiBaseUrl$apiEndpointPowas'));

  Future<dynamic> get24h({required int minDiv}) async =>
      getJson(Uri.parse('$apiBaseUrl$apiEndpoint24h?minDiv=$minDiv'));

  Future<dynamic> getInterval({
    required DateTime start,
    required DateTime end,
    required int minDiv,
  }) async => getJson(
    Uri.parse(
      '$apiBaseUrl$apiEndpointInterval'
      '?start=${start.toIso8601String()}'
      '&end=${end.toIso8601String()}'
      '&minDiv=$minDiv',
    ),
  );

  Future<dynamic> getJson(Uri uri) async {
    final response = await _httpDataProvider.get(uri, headers: _headers);

    if (response.statusCode == 401) {
      throw Exception('A valid bearer token is required.');
    }
    if (response.statusCode == 403) {
      throw Exception(
        'This token does not allow write access or is unauthorized.',
      );
    }

    try {
      final decoded = json.decode(response.body);
      if (response.statusCode != 200) {
        if (decoded is Map && decoded.containsKey('error')) {
          throw Exception(decoded['error']);
        }
        throw Exception('Server error (${response.statusCode})');
      }
      return decoded;
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Failed to parse response: ${response.body}');
    }
  }
}
