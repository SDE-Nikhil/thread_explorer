import 'package:flutter/material.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../core/constants/ui_layout_constants.dart';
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

  static double get _depthIndent => UiLayoutConstants.threadDepthIndent;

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

  String _parentAuthorDisplay(AppLocalizations l10n) {
    final a = row.parentAuthor;
    if (a == null || a.trim().isEmpty) {
      return l10n.parentCommentFallback;
    }
    return a;
  }

  String _timeagoLocaleCode(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    if (code == 'es' || code == 'hi') {
      return code;
    }
    return 'en';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final node = row.node;
    final hasReplies = row.directChildCount > 0;
    final collapsed = row.isCollapsed;
    final relative = timeago.format(
      node.createdAt,
      locale: _timeagoLocaleCode(context),
    );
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
                            l10n.topLevelComment,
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
                                  TextSpan(text: l10n.directReplyPrefix),
                                  TextSpan(
                                    text: _parentAuthorDisplay(l10n),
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
                                    ? l10n.tooltipExpandReplies
                                    : l10n.tooltipCollapseReplies,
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
                                message: l10n.tooltipNoNestedReplies,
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
                                node.author ?? l10n.deletedLabel,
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
                                  l10n.depthLabel(row.depth),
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
                            ? l10n.nestedRepliesHidden(row.directChildCount)
                            : l10n.directRepliesBelow(row.directChildCount),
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
                        l10n.deletedLabel,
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
                        l10n.deletedLabel,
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
