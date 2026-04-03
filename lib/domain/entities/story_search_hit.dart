/// One row from HN Algolia search; [threadId] is always the story to open.
class StorySearchHit {
  const StorySearchHit({
    required this.threadId,
    required this.title,
    this.subtitle,
  });

  final int threadId;
  final String title;
  final String? subtitle;
}
