import 'package:http/http.dart';

class HttpDataProvider {
  static final Client _client = Client();

  Future<Response> get(Uri uri, {Map<String, String>? headers}) async =>
      _client.get(uri, headers: headers);
}
