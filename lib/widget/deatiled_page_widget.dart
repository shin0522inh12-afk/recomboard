

import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/post_model.dart';

class DeatiledPageWidget extends StatelessWidget {
  final Post post;

  const DeatiledPageWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(post.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(post.content),
      ),
    );
  }
}