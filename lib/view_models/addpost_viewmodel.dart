import 'dart:io';
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/cloudinary_service.dart';
import '../services/firestore_service.dart';

class AddPostViewModel extends ChangeNotifier {
  final CloudinaryService _cloud = CloudinaryService();
  final FirestoreService _fs = FirestoreService();
  bool isLoading = false;

  Future<String?> addPost(File image, String caption, String authorId) async {
    try {
      isLoading = true;
      notifyListeners();

      final url = await _cloud.uploadImage(image);
      if (url == null) return "Failed to upload image";

      final post = Post(
        id: '',
        imageUrl: url,
        caption: caption,
        authorId: authorId,
        likes: [],
        createdAt: DateTime.now(),
      );

      await _fs.addPost(post);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
