import 'hn_item_type.dart';

/// A single comment in the thread tree (domain model — no JSON parsing here).
class CommentNode {
  const CommentNode({
    required this.id,
    required this.createdAt,
    required this.children,
    this.author,
    this.htmlBody,
    this.isDead = false,
    this.isDeleted = false,
  });

  final int id;
  final String? author;
  final String? htmlBody;
  final DateTime createdAt;
  final bool isDead;
  final bool isDeleted;
  final List<CommentNode> children;

  /// Direct replies count (shown when collapsed).
  int get childCount => children.length;

  /// Treat as missing content per API / moderation signals.
  bool get isUnavailable {
    bool blank(String? s) => s == null || s.trim().isEmpty;
    return isDead || isDeleted || (blank(htmlBody) && blank(author));
  }
}

/// Fetched thread: either a story whose comments are [topLevelComments],
/// or a single comment tree rooted at [topLevelComments].single.
class LoadedThread {
  const LoadedThread({
    required this.requestedId,
    required this.rootType,
    required this.topLevelComments,
    this.rootTitle,
    this.rootUrl,
    this.rootAuthor,
  });

  final int requestedId;
  final HnItemType rootType;
  final String? rootTitle;
  final String? rootUrl;
  final String? rootAuthor;
  final List<CommentNode> topLevelComments;
}
