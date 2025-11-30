

import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/post_provider.dart';
import 'package:flutter_application_1/widget/deatiled_page_widget.dart';
import 'package:provider/provider.dart';

/// 投稿を一覧表示するウィジェット
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<PostProvider>().posts;

    return posts.isEmpty
      // 投稿件数が0の場合
      ? Center(
        child: Text("No Posts"),
      )
      // 一覧表示
      : ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = context.watch<PostProvider>().posts[index];
          return ListTile(
            title: Text(post.title),
            onTap: () {
              // 投稿内容を表示
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) {
                  return DeatiledPageWidget(post: post);
                })
              );
            },
          );
        }
      );
  }
}