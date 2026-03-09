import 'package:flutter/material.dart';
import 'repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final repo = PostRepository();
  final ScrollController _scrollController = ScrollController();

  List posts = [];

  bool loading = false;

  int start = 0;
  int limit = 5;

  @override
  void initState() {
    super.initState();

    loadMore();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {

        loadMore();
      }
    });
  }

  // ignore: strict_top_level_inference
  loadMore() async {

    if (loading) return;

    setState(() {
      loading = true;
    });

    final newPosts = await repo.getPosts(start, limit);

    setState(() {
      start += limit;
      posts.addAll(newPosts);
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Pagination Cache Demo"),
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: posts.length + 1,
        itemBuilder: (context, index) {

          if (index < posts.length) {

            final post = posts[index];

            return ListTile(
              title: Text(post['title']),
              subtitle: Text(post['body']),
            );

          } else {

            return Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Scroll to load more"),
              ),
            );
          }
        },
      ),
    );
  }
}