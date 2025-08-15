class BlogPost {
  final int id;
  final String title;
  final String content;
  final DateTime postedAt;
  final String? imageUrl;
  final String? author;
  final String? excerpt;

  BlogPost({
    required this.id,
    required this.title,
    required this.content,
    required this.postedAt,
    this.imageUrl,
    this.author,
    this.excerpt,

  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      postedAt: DateTime.parse(json['postedAt']),
      imageUrl: json['imageUrl'],
      author: json['author'],
      excerpt: json['excerpt'],
    );
  }
}