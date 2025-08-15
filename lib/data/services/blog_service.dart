import 'package:wine_bubbles_now/core/app_logger.dart';
import 'package:wine_bubbles_now/data/models/blog_post.dart';
import 'package:wine_bubbles_now/data/repositories/blog_repository.dart';

class BlogService {
  final BlogRepository _blogRepository;

  BlogService(this._blogRepository);

  Future<List<BlogPost>> getLatestPosts({
    int limit = 10,
    bool sortByNewest = true,
  }) async {
    try {
      final posts = await _blogRepository.getBlogPosts();
      posts.sort((a, b) => sortByNewest
          ? b.postedAt.compareTo(a.postedAt)
          : a.postedAt.compareTo(b.postedAt));
      return posts.take(limit).toList();
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch latest posts', e, stackTrace);
      throw BlogServiceException('Failed to fetch latest posts', e, stackTrace);
    }
  }

  Future<BlogPost> getPostDetails(int postId) async {
    try {
      final post = await _blogRepository.getBlogPostById(postId);
      return post;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch post $postId', e, stackTrace);
      throw BlogServiceException('Failed to fetch post details', e, stackTrace);
    }
  }

  Future<List<BlogPost>> searchPosts(String query) async {
    try {
      if (query.isEmpty) return [];
      final queryLower = query.toLowerCase();
      final posts = await _blogRepository.getBlogPosts();

      return posts.where((post) {
        return post.title.toLowerCase().contains(queryLower) ||
            post.content.toLowerCase().contains(queryLower) ||
            (post.excerpt?.toLowerCase().contains(queryLower) ?? false);
      }).toList();
    } catch (e, stackTrace) {
      AppLogger.error('Failed to search posts', e, stackTrace);
      throw BlogServiceException('Failed to search posts', e, stackTrace);
    }
  }

  Future<List<BlogPost>> getPostsByAuthor(String authorName) async {
    try {
      if (authorName.isEmpty) return [];
      final nameLower = authorName.toLowerCase();
      final posts = await _blogRepository.getBlogPosts();

      return posts.where((post) {
        return (post.author?.toLowerCase().contains(nameLower) ?? false);
      }).toList();
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch posts by author', e, stackTrace);
      throw BlogServiceException('Failed to fetch by author', e, stackTrace);
    }
  }

  Future<List<BlogPost>> getPostsWithImages() async {
    try {
      final posts = await _blogRepository.getBlogPosts();
      return posts.where((post) => post.imageUrl != null).toList();
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch posts with images', e, stackTrace);
      throw BlogServiceException('Failed to fetch posts with images', e, stackTrace);
    }
  }
}

class BlogServiceException implements Exception {
  final String message;
  final dynamic error;
  final StackTrace stackTrace;

  BlogServiceException(this.message, this.error, this.stackTrace);

  @override
  String toString() => 'BlogServiceException: $message\n$error';
}

class BlogPostNotFoundException implements Exception {
  final int postId;
  BlogPostNotFoundException(this.postId);

  @override
  String toString() => 'BlogPostNotFoundException: Post $postId not found';
}
