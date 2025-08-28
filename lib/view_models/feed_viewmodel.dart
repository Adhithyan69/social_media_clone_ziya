import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/firestore_service.dart';

class FeedViewModel extends ChangeNotifier {
  final FirestoreService _fs = FirestoreService();

  Stream<List<Post>> get postsStream => _fs.streamPosts();

  Future<void> toggleLike(String postId, String userId, bool like) async {
    await _fs.toggleLike(postId, userId, like);
  }
}
