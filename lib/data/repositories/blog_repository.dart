// lib/data/repositories/blog_repository.dart
import 'package:wine_bubbles_now/data/models/blog_post.dart';
import 'package:wine_bubbles_now/data/repositories/base_repository.dart';

class BlogRepository extends BaseRepository {
  BlogRepository(super.apiService);

  Future<List<BlogPost>> getBlogPosts() async {
    final response = await apiService.get('blog/posts');
    return (response as List).map((json) => BlogPost.fromJson(json)).toList();
  }

  Future<BlogPost> getBlogPostById(int id) async {
    final response = await apiService.get('blog/posts/$id');
    return BlogPost.fromJson(response);
  }

  Future<List<BlogPost>> getFeaturedPosts() async {
    final response = await apiService.get('blog/posts/featured');
    return (response as List).map((json) => BlogPost.fromJson(json)).toList();
  }
}