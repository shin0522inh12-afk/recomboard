
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/const/app_const.dart';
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
      .collection(AppConst.postCollection)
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
        .collection(AppConst.postCollection)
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
      .collection(AppConst.postCollection)
      .doc(post.id)
      .delete();
    // ローカルのリストから削除
    posts.removeAt(index);
    notifyListeners();
  }

  /// 投稿を編集する
  ///
  /// [id] 編集する投稿のID
  /// [title] 新しいタイトル
  /// [content] 新しい内容
  Future<void> editPost(String id, String title, String content) async {
    // DBを更新
    await FirebaseFirestore.instance
      .collection(AppConst.postCollection)
      .doc(id)
      .update({
        'title': title,
        'content': content,
      });
    // ローカルのリストを更新
    final index = posts.indexWhere((post) => post.id == id);
    if (index != -1) {
      posts[index] = Post(id: id, title: title, content: content);
      notifyListeners();
    }
  }
}