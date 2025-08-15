import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/features/blog/blog_provider.dart';
import 'package:wine_bubbles_now/features/blog/component/blog_card.dart';
import 'package:wine_bubbles_now/core/routes.dart'; // Import your AppRoutes

class BlogListScreen extends ConsumerStatefulWidget {
  const BlogListScreen({super.key});

  @override
  ConsumerState<BlogListScreen> createState() => _BlogListScreenState();
}

class _BlogListScreenState extends ConsumerState<BlogListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(blogProvider.notifier).loadBlogPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(blogProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wine Blogs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Implement search functionality if needed
            },
          ),
        ],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: () => ref.read(blogProvider.notifier).loadBlogPosts(),
        child: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: state.blogPosts.length,
          itemBuilder: (context, index) {
            final post = state.blogPosts[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: BlogCard(
                title: post.title,
                imageUrl: post.imageUrl,
                author: post.author,
                date: post.date,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.blogDetail, // Use AppRoutes for navigation
                    arguments: {'id': post.id},
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}