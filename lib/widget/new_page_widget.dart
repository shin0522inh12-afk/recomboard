

import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/post_provider.dart';
import 'package:provider/provider.dart';

class NewPageWidget extends StatefulWidget {
  const NewPageWidget({super.key});

  @override
  State<StatefulWidget> createState() => _NewPageWidget();
}

class _NewPageWidget extends State<NewPageWidget> {
  /// タイトルを入力
  final TextEditingController titleController = TextEditingController();

  /// 内容を入力
  final TextEditingController contentController = TextEditingController();

  @override
  /// 画面削除時の処理
  void dispose() {
    super.dispose();
    titleController.dispose();
    contentController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text("New Post"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // タイトルを入力
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title"
              ),
            ),
            SizedBox(
              height: 16,
            ),
            // 内容を入力
            TextField(
              controller: contentController,
              decoration: InputDecoration(
                labelText: "content"
              ),
            ),
            SizedBox(
              height: 32
            ),
            ElevatedButton(
              onPressed: () {
                // 投稿
                context.read<PostProvider>().addPost(
                  titleController.text,
                  contentController.text,
                );
                Navigator.pop(context);
              },
              child: Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}