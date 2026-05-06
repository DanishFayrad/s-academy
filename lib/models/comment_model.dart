class CommentModel {
  final String id;
  final String username;
  final String text;
  final String timeAgo;
  int likes;
  List<CommentModel> replies;

  CommentModel({
    required this.id,
    required this.username,
    required this.text,
    required this.timeAgo,
    this.likes = 0,
    this.replies = const [],
  });

  CommentModel copyWith({
    String? id,
    String? username,
    String? text,
    String? timeAgo,
    int? likes,
    List<CommentModel>? replies,
  }) {
    return CommentModel(
      id: id ?? this.id,
      username: username ?? this.username,
      text: text ?? this.text,
      timeAgo: timeAgo ?? this.timeAgo,
      likes: likes ?? this.likes,
      replies: replies ?? this.replies,
    );
  }
}