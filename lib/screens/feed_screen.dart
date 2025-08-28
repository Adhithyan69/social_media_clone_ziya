import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sm_clone_ziya/constants/text_constants.dart';
import '../models/post.dart';
import '../view_models/feed_viewmodel.dart';
import '../view_models/auth_viewmodel.dart';
import '../services/session_service.dart';
import 'add_post_screen.dart';
import '../widgets/post_tile.dart';

class FeedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final feedVm = context.watch<FeedViewModel>();
    final authVm = context.watch<AuthViewModel>();
    final userId = SessionService.userId ?? authVm.currentUser?.uid;

    Future<void> _confirmLogout() async {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Logout'),
          content: Text(TextConstants.textLogOutMsg),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(
                'Cancel',
                style: TextStyle(color: TextConstants.primaryColor),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(
                'Logout',
                style: TextStyle(color: TextConstants.logOutClr),
              ),
            ),
          ],
        ),
      );

      if (confirm == true) {
        await authVm.signOut();
        Navigator.pushReplacementNamed(context, TextConstants.routeLogin);
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          TextConstants.appName,
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: _confirmLogout,
            icon: Icon(Icons.logout, color: Colors.white),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                TextConstants.primaryColor,
                TextConstants.darkBackground,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent[700],
        child: Icon(Icons.add_box_outlined, color: Colors.black),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddPostScreen()),
        ),
      ),
      body: StreamBuilder<List<Post>>(
        stream: feedVm.postsStream,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(
              child: CupertinoActivityIndicator(color: Colors.tealAccent[700]),
            );
          }

          if (!snap.hasData || snap.data!.isEmpty) {
            return Center(
              child: Text(
                TextConstants.textNoPosts,
                style: TextStyle(color: Colors.grey[400], fontSize: 16),
              ),
            );
          }

          final posts = snap.data!;

          return ListView.separated(
            itemCount: posts.length,
            separatorBuilder: (_, __) => SizedBox(height: 12),
            itemBuilder: (ctx, i) =>
                PostTile(post: posts[i], currentUserId: userId ?? ''),
          );
        },
      ),
    );
  }
}
