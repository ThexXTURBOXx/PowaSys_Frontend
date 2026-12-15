import 'package:http/http.dart';
import 'package:http/retry.dart';

class HttpDataProvider {
  static final Client _client = RetryClient(Client());

  Future<Response> get(Uri uri, {Map<String, String>? headers}) async =>
      _client.get(uri, headers: headers);
}
