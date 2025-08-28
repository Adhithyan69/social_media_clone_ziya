import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/post.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Post>> streamPosts() {
    return _db
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Post.fromDoc(d)).toList());
  }

  Future<void> addPost(Post post) async {
    final docRef = _db.collection('posts').doc();
    await docRef.set(post.toMap());
  }

  Future<void> toggleLike(String postId, String userId, bool like) async {
    final ref = _db.collection('posts').doc(postId);
    await _db.runTransaction((tx) async {
      final snapshot = await tx.get(ref);
      if (!snapshot.exists) return;

      final data = snapshot.data()!;
      List<String> likesList = [];
      if (data['likes'] != null && data['likes'] is List) {
        likesList = List<String>.from(
          (data['likes'] as List).map((e) => e.toString()),
        );
      }

      if (like) {
        if (!likesList.contains(userId)) likesList.add(userId);
      } else {
        likesList.remove(userId);
      }

      tx.update(ref, {'likes': likesList});
    });
  }
}
