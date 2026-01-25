

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/post_provider.dart';
import 'package:flutter_application_1/widget/deatiled_page_widget.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/widget/new_page_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
/// 投稿を一覧表示するウィジェット
class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    log('HomePage initState started');
    // 投稿を取得
    context.read<PostProvider>().loadPost();
    log('HomePage loadPost end');
  }
  @override
  Widget build(BuildContext context) {
    final posts = context.watch<PostProvider>().posts;
    return posts.isEmpty
      // 投稿件数が0の場合
      ? Center(
        child: Text("No Posts"),
      )
      // 一覧表示
      : ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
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
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 投稿編集する場合の処理
                IconButton(
                  onPressed: () => _editPost(context, index),
                  icon: const Icon(Icons.edit),
                ),
                // 投稿削除する場合の処理
                IconButton(
                  onPressed: () => _deletePost(context, index),
                  icon: const Icon(Icons.delete) 
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      );
  }
}

/// 投稿を削除する
void _deletePost(BuildContext context, int index) {
  log('Deleting post at index: $index');
  context.read<PostProvider>().deletePost(index);
  log('Post at index $index deleted');
}

/// 投稿を編集する
void _editPost(BuildContext context, int index) {
  log('Editing post at index: $index');
  final post = context.read<PostProvider>().posts[index];
  // 編集画面に遷移
  log('Navigating to edit page for post id: ${post.id}');
  Navigator.of(context).push(MaterialPageRoute(builder: (context) {
    return NewPageWidget(post: post);
  }));
}