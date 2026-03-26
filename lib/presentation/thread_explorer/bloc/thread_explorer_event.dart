import 'package:equatable/equatable.dart';

sealed class ThreadExplorerEvent extends Equatable {
  const ThreadExplorerEvent();

  @override
  List<Object?> get props => [];
}

/// Load (or reload) the thread for the bloc’s [itemId].
final class ThreadExplorerLoadRequested extends ThreadExplorerEvent {
  const ThreadExplorerLoadRequested();
}

/// Pull-to-refresh or retry after failure.
final class ThreadExplorerReloadRequested extends ThreadExplorerEvent {
  const ThreadExplorerReloadRequested();
}

final class ThreadExplorerCollapseToggled extends ThreadExplorerEvent {
  const ThreadExplorerCollapseToggled(this.commentId);

  final int commentId;

  @override
  List<Object?> get props => [commentId];
}
