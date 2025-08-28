import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sm_clone_ziya/models/post.dart';
import 'package:sm_clone_ziya/view_models/feed_viewmodel.dart';

class PostTile extends StatefulWidget {
  final Post post;
  final String currentUserId;
  const PostTile({required this.post, required this.currentUserId});

  @override
  _PostTileState createState() => _PostTileState();
}

class _PostTileState extends State<PostTile>
    with SingleTickerProviderStateMixin {
  bool _showHeart = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void _onDoubleTap(FeedViewModel vm) {
    if (!widget.post.likes.contains(widget.currentUserId)) {
      vm.toggleLike(widget.post.id, widget.currentUserId, true);
    }

    setState(() => _showHeart = true);
    _controller.forward(from: 0).then((_) {
      Future.delayed(Duration(milliseconds: 200), () {
        if (mounted) setState(() => _showHeart = false);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<FeedViewModel>();
    final liked = widget.post.likes.contains(widget.currentUserId);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.post.imageUrl.isNotEmpty)
            GestureDetector(
              onDoubleTap: () => _onDoubleTap(vm),
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.network(
                      widget.post.imageUrl,
                      height: 340,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 240,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.4),
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    if (_showHeart)
                      ScaleTransition(
                        scale: _scaleAnimation,
                        child: Icon(
                          Icons.favorite,
                          color: Colors.redAccent.withOpacity(0.6),
                          size: 100,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.post.caption,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Divider(color: Colors.grey.shade800),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.post.likes.length} likes',
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                    IconButton(
                      icon: Icon(
                        liked ? Icons.favorite : Icons.favorite_border,
                        color: liked ? Colors.redAccent : Colors.grey[400],
                      ),
                      onPressed: () => vm.toggleLike(
                        widget.post.id,
                        widget.currentUserId,
                        !liked,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
