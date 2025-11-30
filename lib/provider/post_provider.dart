

import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/post_model.dart';

class PostProvider extends ChangeNotifier {
  /// ポスト
  List<Post> posts = [];

  /// 投稿を追加する
  /// 
  /// 
  void addPost(String title, String content) {
    posts.add(
      Post(
        id: DateTime.now().millisecondsSinceEpoch.toInt(),
        title: title,
        content: content
      )
    );
    notifyListeners();
  }
}