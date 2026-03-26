import 'comment_node.dart';

/// One visible row after applying collapse state (pure domain projection).
class ThreadVisibleRow {
  const ThreadVisibleRow({
    required this.node,
    required this.depth,
    required this.isCollapsed,
    required this.directChildCount,
    this.parentAuthor,
    this.parentId,
  });

  final CommentNode node;
  final int depth;
  final bool isCollapsed;
  final int directChildCount;

  /// Immediate parent comment (for hierarchy labels); null for top-level rows.
  final String? parentAuthor;
  final int? parentId;

  bool get isTopLevel => depth == 0;
}

/// Flattens a forest of [roots] for lazy list rendering; skips descendants of
/// collapsed nodes.
List<ThreadVisibleRow> flattenVisibleThread(
  List<CommentNode> roots,
  Set<int> collapsedIds,
) {
  final rows = <ThreadVisibleRow>[];

  void visit(
    CommentNode node,
    int depth,
    CommentNode? parent,
    bool underCollapsedAncestor,
  ) {
    if (underCollapsedAncestor) {
      return;
    }
    final collapsed = collapsedIds.contains(node.id);
    rows.add(
      ThreadVisibleRow(
        node: node,
        depth: depth,
        isCollapsed: collapsed,
        directChildCount: node.childCount,
        parentAuthor: parent?.author,
        parentId: parent?.id,
      ),
    );
    final hideBelow = collapsed;
    for (final child in node.children) {
      visit(child, depth + 1, node, hideBelow);
    }
  }

  for (final root in roots) {
    visit(root, 0, null, false);
  }
  return rows;
}
