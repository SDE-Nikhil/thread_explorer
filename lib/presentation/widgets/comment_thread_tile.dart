import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../domain/entities/thread_visible_row.dart';
import 'rich_comment_html.dart';

class CommentThreadTile extends StatelessWidget {
  const CommentThreadTile({
    super.key,
    required this.row,
    required this.onToggleCollapse,
  });

  final ThreadVisibleRow row;
  final VoidCallback onToggleCollapse;

  /// Extra horizontal inset per nesting level (beyond the card padding).
  static const double _depthIndent = 12;

  Color _accentForDepth(ColorScheme scheme, int depth) {
    final hues = <Color>[
      scheme.primary,
      scheme.tertiary,
      scheme.secondary,
      scheme.primaryContainer,
      scheme.tertiaryContainer,
      scheme.secondaryContainer,
    ];
    return hues[depth % hues.length];
  }

  Color _surfaceTint(ThemeData theme, int depth) {
    final base = theme.colorScheme.surfaceContainerLow;
    if (depth == 0) {
      return base;
    }
    final t = (depth * 0.04).clamp(0.0, 0.2);
    return Color.lerp(base, theme.colorScheme.surfaceContainerHigh, t) ?? base;
  }

  String _parentLabel() {
    final a = row.parentAuthor;
    if (a == null || a.trim().isEmpty) {
      return 'parent comment';
    }
    return a;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final node = row.node;
    final hasReplies = row.directChildCount > 0;
    final collapsed = row.isCollapsed;
    final relative = timeago.format(node.createdAt, locale: 'en');
    final accent = _accentForDepth(scheme, row.depth);
    final indent = row.depth * _depthIndent;

    return Padding(
      padding: EdgeInsets.fromLTRB(12 + indent, 4, 12, 4),
      child: Material(
        color: _surfaceTint(theme, row.depth),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: hasReplies ? onToggleCollapse : null,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: accent, width: 5),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 12, 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (row.isTopLevel)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.forum_outlined,
                            size: 16,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Top-level comment',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.subdirectory_arrow_right_rounded,
                            size: 20,
                            color: accent,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  height: 1.35,
                                ),
                                children: [
                                  const TextSpan(text: 'Direct reply to '),
                                  TextSpan(
                                    text: _parentLabel(),
                                    style: TextStyle(
                                      color: scheme.onSurface,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  if (row.parentId != null)
                                    TextSpan(
                                      text: '  ·  #${row.parentId}',
                                      style: TextStyle(
                                        color: scheme.onSurfaceVariant
                                            .withValues(alpha: 0.85),
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'monospace',
                                        fontSize: 11,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 32,
                        child: hasReplies
                            ? Tooltip(
                                message: collapsed
                                    ? 'Expand replies'
                                    : 'Collapse replies',
                                child: Text(
                                  collapsed ? '[+]' : '[−]',
                                  style:
                                      theme.textTheme.titleSmall?.copyWith(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.w700,
                                    color: scheme.primary,
                                  ),
                                ),
                              )
                            : Tooltip(
                                message: 'No nested replies',
                                child: Icon(
                                  Icons.remove,
                                  size: 18,
                                  color: scheme.outline
                                      .withValues(alpha: 0.35),
                                ),
                              ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              Text(
                                node.author ?? '[deleted]',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '·',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                relative,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Depth ${row.depth}',
                                  style:
                                      theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              Text(
                                '·',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                '#${node.id}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontFamily: 'monospace',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (hasReplies)
                    Padding(
                      padding: const EdgeInsets.only(top: 4, left: 32),
                      child: Text(
                        collapsed
                            ? '${row.directChildCount} nested ${row.directChildCount == 1 ? 'reply' : 'replies'} hidden — tap to show'
                            : '${row.directChildCount} direct ${row.directChildCount == 1 ? 'reply' : 'replies'} below — tap row to hide',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurfaceVariant
                              .withValues(alpha: 0.9),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  if (!collapsed) ...[
                    const SizedBox(height: 8),
                    if (node.isUnavailable)
                      Text(
                        '[deleted]',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                        ),
                      )
                    else if (node.htmlBody != null &&
                        node.htmlBody!.trim().isNotEmpty)
                      RichCommentHtml(html: node.htmlBody!)
                    else
                      Text(
                        '[deleted]',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
