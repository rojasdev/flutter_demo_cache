import 'package:hive/hive.dart';
import 'api_service.dart';

class PostRepository {

  final ApiService api = ApiService();
  final box = Hive.box('cacheBox');

  Future<List<dynamic>> getPosts(int start, int limit) async {

    List cached = box.get('posts', defaultValue: []);

    if (cached.length >= start + limit) {
      //print("Serving from cache");
      return cached.sublist(start, start + limit);
    }

    //print("Fetching from API");

    final newPosts = await api.fetchPosts(start, limit);

    cached.addAll(newPosts);

    box.put('posts', cached);

    return newPosts;
  }
}