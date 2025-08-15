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