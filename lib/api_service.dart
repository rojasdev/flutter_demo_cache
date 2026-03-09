import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  Future<List<dynamic>> fetchPosts(int start, int limit) async {

    final response = await http.get(
      Uri.parse(
        'https://jsonplaceholder.typicode.com/posts?_start=$start&_limit=$limit'
      ),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load posts");
    }
  }
}