

import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/app_const.dart';
import 'package:flutter_application_1/provider/post_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/model/post_model.dart';

class NewPageWidget extends StatefulWidget {
  /// 投稿編集用のPostモデル
  final Post? post;
  const NewPageWidget({super.key, this.post});

  @override
  State<StatefulWidget> createState() => _NewPageWidget();
}

class _NewPageWidget extends State<NewPageWidget> {
  /// タイトルを入力
  final TextEditingController titleController = TextEditingController();

  /// 内容を入力
  final TextEditingController contentController = TextEditingController();

  /// 画面作成時の処理
  @override
  void initState() {
    super.initState();
    // 編集用のPostモデルが渡された場合、タイトルと内容を設定
    if (widget.post != null) {
      titleController.text = widget.post!.title;
      contentController.text = widget.post!.content;
    }
  }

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
        title: widget.post == null
          ? Text("New Post")
          : Text("Edit Post")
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
              height: AppConst.postTitleBoxHeight,
            ),
            // 内容を入力
            TextField(
              controller: contentController,
              maxLines: AppConst.postContentMinLines,
              decoration: InputDecoration(
                labelText: "content"
              ),
            ),
            SizedBox(
              height: AppConst.postContentBoxHeight, 
            ),
            ElevatedButton(
              onPressed: () {
                if (widget.post != null) {
                  // 編集
                  context.read<PostProvider>().editPost(
                    widget.post!.id,
                    titleController.text,
                    contentController.text,
                  );
                  Navigator.pop(context);
                  return;
                }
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