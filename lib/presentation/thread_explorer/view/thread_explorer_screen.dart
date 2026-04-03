import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import '../../../domain/entities/comment_node.dart';
import '../../../domain/entities/hn_item_type.dart';
import '../../../domain/entities/thread_visible_row.dart';
import '../../../domain/usecases/load_thread_usecase.dart';
import '../../widgets/comment_thread_tile.dart';
import '../../widgets/language_menu_button.dart';
import '../bloc/thread_explorer_bloc.dart';
import '../bloc/thread_explorer_event.dart';
import '../bloc/thread_explorer_state.dart';

class ThreadExplorerScreen extends StatelessWidget {
  const ThreadExplorerScreen({super.key, required this.itemId});

  final int itemId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => ThreadExplorerBloc(
        loadThread: context.read<LoadThreadUseCase>(),
        itemId: itemId,
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: Text(l10n.threadScreenTitle(itemId)),
          actions: const [
            LanguageMenuButton(),
          ],
        ),
        body: BlocBuilder<ThreadExplorerBloc, ThreadExplorerState>(
          builder: (context, state) {
            return switch (state) {
              ThreadExplorerLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
              ThreadExplorerSuccess(:final thread, :final collapsedIds) =>
                _SuccessBody(
                  thread: thread,
                  collapsedIds: collapsedIds,
                ),
              ThreadExplorerFailure(:final message) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.errorCouldNotLoad,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () => context.read<ThreadExplorerBloc>().add(
                                const ThreadExplorerReloadRequested(),
                              ),
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}

class _SuccessBody extends StatelessWidget {
  const _SuccessBody({
    required this.thread,
    required this.collapsedIds,
  });

  final LoadedThread thread;
  final Set<int> collapsedIds;

  Future<void> _onRefresh(BuildContext context) async {
    context.read<ThreadExplorerBloc>().add(
          const ThreadExplorerReloadRequested(),
        );
    await context.read<ThreadExplorerBloc>().stream.firstWhere(
          (s) => s is ThreadExplorerSuccess || s is ThreadExplorerFailure,
        );
  }

  bool _showStoryBanner(LoadedThread t) {
    return t.rootType == HnItemType.story ||
        t.rootType == HnItemType.job ||
        t.rootType == HnItemType.poll;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rows = flattenVisibleThread(
      thread.topLevelComments,
      collapsedIds,
    );

    return RefreshIndicator(
      onRefresh: () => _onRefresh(context),
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (_showStoryBanner(thread))
            SliverToBoxAdapter(
              child: _StoryBanner(thread: thread),
            ),
          if (rows.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  l10n.noCommentsInThread,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final row = rows[index];
                  return RepaintBoundary(
                    key: ValueKey<int>(row.node.id),
                    child: CommentThreadTile(
                      row: row,
                      onToggleCollapse: () => context.read<ThreadExplorerBloc>().add(
                            ThreadExplorerCollapseToggled(row.node.id),
                          ),
                    ),
                  );
                },
                childCount: rows.length,
                addAutomaticKeepAlives: false,
                addRepaintBoundaries: false,
              ),
            ),
        ],
      ),
    );
  }
}

class _StoryBanner extends StatelessWidget {
  const _StoryBanner({required this.thread});

  final LoadedThread thread;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final title = thread.rootTitle;
    if (title == null || title.isEmpty) {
      return const SizedBox.shrink();
    }
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (thread.rootUrl != null && thread.rootUrl!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                thread.rootUrl!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
