import 'package:flutter/material.dart';
import '../models/comment_model.dart';

class CommentProvider extends ChangeNotifier {
  List<CommentModel> _comments = [
    CommentModel(
      id: '1',
      username: 'Pedrog Adelha',
      text: 'Flipping the cassette while reading/examining the fg old-out cover 😂',
      timeAgo: '1 day ago',
      likes: 1,
      replies: [
        CommentModel(
          id: '1_1',
          username: 'Response 1',
          text: 'Haha same here!',
          timeAgo: '1 day ago',
          likes: 0,
          replies: [],
        ),
        CommentModel(
          id: '1_2',
          username: 'Response 2',
          text: 'Classic move 😂',
          timeAgo: '1 day ago',
          likes: 0,
          replies: [],
        ),
      ],
    ),
    CommentModel(
      id: '2',
      username: 'Aexandre Estolano',
      text: 'No wonder they say that you need to be able to leave in time. The clearest examples of this are Lam and Alonso',
      timeAgo: '3 days ago',
      likes: 5,
      replies: [],
    ),
  ];

  List<CommentModel> get comments => _comments;

  int get totalCommentsCount {
    int count = _comments.length;
    for (var comment in _comments) {
      count += _countReplies(comment.replies);
    }
    return count;
  }

  int _countReplies(List<CommentModel> replies) {
    int count = replies.length;
    for (var reply in replies) {
      count += _countReplies(reply.replies);
    }
    return count;
  }

  void addComment(String username, String text) {
    final newComment = CommentModel(
      id: DateTime.now().toString(),
      username: username,
      text: text,
      timeAgo: 'Just now',
      likes: 0,
      replies: [],
    );
    _comments.insert(0, newComment);
    notifyListeners();
  }

  void addReply(String parentId, String username, String text) {
    void addReplyRecursively(List<CommentModel> comments) {
      for (var i = 0; i < comments.length; i++) {
        if (comments[i].id == parentId) {
          comments[i].replies.insert(
            0,
            CommentModel(
              id: DateTime.now().toString(),
              username: username,
              text: text,
              timeAgo: 'Just now',
              likes: 0,
              replies: [],
            ),
          );
          return;
        }
        addReplyRecursively(comments[i].replies);
      }
    }
    addReplyRecursively(_comments);
    notifyListeners();
  }

  void toggleLike(String commentId) {
    void toggleLikeRecursively(List<CommentModel> comments) {
      for (var i = 0; i < comments.length; i++) {
        if (comments[i].id == commentId) {
          comments[i].likes += 1;
          return;
        }
        toggleLikeRecursively(comments[i].replies);
      }
    }
    toggleLikeRecursively(_comments);
    notifyListeners();
  }
}