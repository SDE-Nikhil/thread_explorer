import 'package:equatable/equatable.dart';

import '../../../domain/entities/comment_node.dart';

sealed class ThreadExplorerState extends Equatable {
  const ThreadExplorerState({required this.itemId});

  final int itemId;

  @override
  List<Object?> get props => [itemId];
}

final class ThreadExplorerLoading extends ThreadExplorerState {
  const ThreadExplorerLoading({required super.itemId});
}

final class ThreadExplorerSuccess extends ThreadExplorerState {
  const ThreadExplorerSuccess({
    required super.itemId,
    required this.thread,
    required this.collapsedIds,
  });

  final LoadedThread thread;
  final Set<int> collapsedIds;

  ThreadExplorerSuccess copyWith({
    LoadedThread? thread,
    Set<int>? collapsedIds,
  }) {
    return ThreadExplorerSuccess(
      itemId: itemId,
      thread: thread ?? this.thread,
      collapsedIds: collapsedIds ?? this.collapsedIds,
    );
  }

  @override
  List<Object?> get props => [itemId, thread, collapsedIds];
}

final class ThreadExplorerFailure extends ThreadExplorerState {
  const ThreadExplorerFailure({
    required super.itemId,
    required this.message,
  });

  final String message;

  @override
  List<Object?> get props => [itemId, message];
}
