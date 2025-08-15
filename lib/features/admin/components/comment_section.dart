import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wine_bubbles_now/data/models/comment.dart';


class CommentSection extends StatelessWidget {
  final List<Comment> comments;
  final Function(String) onCommentAdded;
  final TextEditingController commentController;

  const CommentSection({
    super.key,
    required this.comments,
    required this.onCommentAdded,
    required this.commentController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final comment = comments[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 16,
                            child: Icon(Icons.person, size: 16),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            comment.author,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(comment.content),
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('MMM d, y - h:mm a').format(comment.date),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        TextField(
          controller: commentController,
          decoration: InputDecoration(
            hintText: 'Add a comment...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            suffixIcon: IconButton(
              icon: const Icon(Icons.send),
              onPressed: () {
                final content = commentController.text.trim();
                if (content.isNotEmpty) {
                  onCommentAdded(content);
                }
              },
            ),
          ),
          minLines: 1,
          maxLines: 3,
        ),
      ],
    );
  }
}