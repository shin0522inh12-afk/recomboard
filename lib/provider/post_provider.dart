
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/post_model.dart';

class PostProvider extends ChangeNotifier {
  /// ポスト
  List<Post> posts = [];

  /// 投稿を追加する
  /// 
  /// 
  Future<void> addPost(String title, String content) async {
    // DBに保存
    final docRef = await FirebaseFirestore.instance
      .collection('posts')
      .add({
        'title': title,
        'content': content,
        'createdAt': FieldValue.serverTimestamp(),
      });
    posts.add(
      Post(
        id: docRef.id,
        title: title,
        content: content,
      )
    );
    notifyListeners();
  }

  /// 投稿を取得する
  /// 
  /// 
  Future<void> loadPost() async {
    try {
      // DBから投稿一覧を取得
      final snapshot = await FirebaseFirestore.instance
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .get();
      // ドキュメントが存在しない場合は空のリストを設定
      if (snapshot.docs.isEmpty) {
        posts = [];
        notifyListeners();
        return;
      }
      log('Loaded ${snapshot.docs.length} posts');
      // ドキュメントをPostモデルに変換してリストに格納
      posts = snapshot.docs.map((doc) {
        return Post(
          id: doc.id,
          title: doc['title'],
          content: doc['content'],
        );
      }).toList();
      notifyListeners();
    } catch (e) {
      log('Error loading posts: $e');
      posts = [];
      notifyListeners();
    }
  }
  
  /// 投稿を削除する
  /// 
  /// [index] 削除する投稿のインデックス
  Future<void> deletePost(int index) async {
    final post = posts[index];
    // DBから削除
    await FirebaseFirestore.instance
      .collection('posts')
      .doc(post.id)
      .delete();
    // ローカルのリストから削除
    posts.removeAt(index);
    notifyListeners();
  }
}