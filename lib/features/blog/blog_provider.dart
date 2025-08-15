import 'package:flutter_riverpod/flutter_riverpod.dart';

final blogProvider = StateNotifierProvider<BlogNotifier, BlogState>((ref) {
  return BlogNotifier();
});

class BlogNotifier extends StateNotifier<BlogState> {
  BlogNotifier() : super(BlogState());

  Future<void> loadBlogPosts() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));

    final wineArtFestivalPost = BlogPost(
      id: 0,
      title: 'Wine & Art Festival – A Toast to Creativity',
      content: '''
The African Diamond recently participated in the Wine & Art Festival, celebrating the fusion of fine wine, exquisite art, and luxury jewelry.

Guests had the chance to experience the elegance of our diamond collection while enjoying some of the finest local wines. The event was a true celebration of South African craftsmanship and creativity.

We are grateful for the incredible turnout and support!

👉 Read more at: https://theafricandiamond.co.za/blogs/Wine_Art-Festival.html
''',
      imageUrl: 'assets/categories/gala.webp',
      author: 'The African Diamond Team',
      date: DateTime.now().subtract(const Duration(days: 1)),
      comments: [
        Comment(
          id: 1,
          author: 'Festival Goer',
          content: 'Loved the fusion of art and wine!',
          date: DateTime.now().subtract(const Duration(hours: 3)),
        ),
      ],
    );

    final galaDinnerPost = BlogPost(
      id: 1,
      title: 'Gala Dinner – The African Diamond',
      content: '''
The African Diamond attended the prestigious Gala Dinner hosted in honor of the nominees for the Top 16 Youth-Owned Brands Awards.

The evening was a celebration of entrepreneurship, excellence, and innovation in South Africa. We were honored to be among such inspiring brands and individuals who are shaping the future.

Thank you to everyone who supported us throughout this journey.

👉 Read more at: https://theafricandiamond.co.za/blogs/Gala-Dinner
''',
      imageUrl: 'assets/categories/airport.webp',
      author: 'The African Diamond Team',
      date: DateTime.now().subtract(const Duration(days: 2)),
      comments: [
        Comment(
          id: 1,
          author: 'Event Attendee',
          content: 'Such a classy evening! Well deserved recognition.',
          date: DateTime.now().subtract(const Duration(hours: 5)),
        ),
      ],
    );

    final africanDiamondPost = BlogPost(
      id: 2,
      title: 'Top 16 Awards - The African Diamond',
      content: '''
The African Diamond has been nominated for several prestigious awards this year.

Our dedication to excellence and quality has been recognized across the industry. Some highlights include:

• Best Online Jewelry Store 2024  
• Excellence in Customer Service  
• Innovation in Sustainable Sourcing  

We are proud to be among the top contenders and continue to strive to bring the best diamonds to our customers.

👉 Read more at: https://theafricandiamond.co.za/blogs/Top16-Awards
''',
      imageUrl: 'assets/categories/top16.webp',
      author: 'The African Diamond Team',
      date: DateTime.now().subtract(const Duration(days: 3)),
      comments: [
        Comment(
          id: 1,
          author: 'Jewelry Lover',
          content: 'Congratulations on the nomination!',
          date: DateTime.now().subtract(const Duration(hours: 6)),
        ),
      ],
    );

    state = state.copyWith(
      isLoading: false,
      blogPosts: [wineArtFestivalPost, galaDinnerPost, africanDiamondPost],
    );
  }

  Future<void> loadBlogPost(int id) async {
    final post = state.blogPosts.firstWhere((p) => p.id == id, orElse: () => throw Exception('Post not found'));
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    state = state.copyWith(isLoading: false, currentPost: post);
  }

  Future<void> addComment(String content) async {
    if (state.currentPost == null) return;

    await Future.delayed(const Duration(milliseconds: 500));

    final newComment = Comment(
      id: state.currentPost!.comments.length + 1,
      author: 'Current User',
      content: content,
      date: DateTime.now(),
    );

    state = state.copyWith(
      currentPost: state.currentPost!.copyWith(
        comments: [...state.currentPost!.comments, newComment],
      ),
    );
  }
}

class BlogState {
  final bool isLoading;
  final List<BlogPost> blogPosts;
  final BlogPost? currentPost;

  BlogState({
    this.isLoading = false,
    this.blogPosts = const [],
    this.currentPost,
  });

  BlogState copyWith({
    bool? isLoading,
    List<BlogPost>? blogPosts,
    BlogPost? currentPost,
  }) {
    return BlogState(
      isLoading: isLoading ?? this.isLoading,
      blogPosts: blogPosts ?? this.blogPosts,
      currentPost: currentPost ?? this.currentPost,
    );
  }
}

class BlogPost {
  final int id;
  final String title;
  final String content;
  final String imageUrl;
  final String author;
  final DateTime date;
  final List<Comment> comments;

  BlogPost({
    required this.id,
    required this.title,
    required this.content,
    required this.imageUrl,
    required this.author,
    required this.date,
    required this.comments,
  });

  BlogPost copyWith({
    int? id,
    String? title,
    String? content,
    String? imageUrl,
    String? author,
    DateTime? date,
    List<Comment>? comments,
  }) {
    return BlogPost(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      author: author ?? this.author,
      date: date ?? this.date,
      comments: comments ?? this.comments,
    );
  }
}

class Comment {
  final int id;
  final String author;
  final String content;
  final DateTime date;

  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.date,
  });

  Comment copyWith({
    int? id,
    String? author,
    String? content,
    DateTime? date,
  }) {
    return Comment(
      id: id ?? this.id,
      author: author ?? this.author,
      content: content ?? this.content,
      date: date ?? this.date,
    );
  }
}
