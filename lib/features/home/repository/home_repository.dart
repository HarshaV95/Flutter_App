import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeRepository {
  Future<List<dynamic>> fetchImages() async {
    final url = Uri.parse('https://picsum.photos/v2/list?page=1&limit=10');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      return json.decode(res.body) as List<dynamic>;
    } else {
      throw Exception('Failed to load images: ${res.statusCode}');
    }
  }
}
