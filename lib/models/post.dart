import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String imageUrl;
  final String caption;
  final String authorId;
  final List<String> likes;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.imageUrl,
    required this.caption,
    required this.authorId,
    required this.likes,
    required this.createdAt,
  });

  factory Post.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    List<String> likesList = [];
    if (data['likes'] != null) {
      if (data['likes'] is List) {
        likesList = List<String>.from(
          (data['likes'] as List).map((e) => e.toString()),
        );
      } else {
        likesList = [];
      }
    }

    return Post(
      id: doc.id,
      imageUrl: data['imageUrl'] ?? '',
      caption: data['caption'] ?? '',
      authorId: data['authorId'] ?? '',
      likes: likesList,
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'caption': caption,
      'authorId': authorId,
      'likes': likes,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
