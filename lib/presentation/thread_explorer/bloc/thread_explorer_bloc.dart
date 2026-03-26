import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/load_thread_usecase.dart';
import 'thread_explorer_event.dart';
import 'thread_explorer_state.dart';

/// ViewModel for [ThreadExplorerView]: orchestrates loading and collapse state.
class ThreadExplorerBloc extends Bloc<ThreadExplorerEvent, ThreadExplorerState> {
  ThreadExplorerBloc({
    required LoadThreadUseCase loadThread,
    required int itemId,
  })  : _loadThread = loadThread,
        _itemId = itemId,
        super(ThreadExplorerLoading(itemId: itemId)) {
    on<ThreadExplorerLoadRequested>(_onLoad);
    on<ThreadExplorerReloadRequested>(_onReload);
    on<ThreadExplorerCollapseToggled>(_onCollapseToggled);
    add(const ThreadExplorerLoadRequested());
  }

  final LoadThreadUseCase _loadThread;
  final int _itemId;

  Future<void> _onLoad(
    ThreadExplorerLoadRequested event,
    Emitter<ThreadExplorerState> emit,
  ) =>
      _load(emit);

  Future<void> _onReload(
    ThreadExplorerReloadRequested event,
    Emitter<ThreadExplorerState> emit,
  ) =>
      _load(emit);

  Future<void> _load(Emitter<ThreadExplorerState> emit) async {
    emit(ThreadExplorerLoading(itemId: _itemId));
    try {
      final thread = await _loadThread(_itemId);
      emit(
        ThreadExplorerSuccess(
          itemId: _itemId,
          thread: thread,
          collapsedIds: {},
        ),
      );
    } catch (e) {
      emit(
        ThreadExplorerFailure(
          itemId: _itemId,
          message: e.toString(),
        ),
      );
    }
  }

  void _onCollapseToggled(
    ThreadExplorerCollapseToggled event,
    Emitter<ThreadExplorerState> emit,
  ) {
    final current = state;
    if (current is! ThreadExplorerSuccess) {
      return;
    }
    final next = Set<int>.from(current.collapsedIds);
    if (next.contains(event.commentId)) {
      next.remove(event.commentId);
    } else {
      next.add(event.commentId);
    }
    emit(current.copyWith(collapsedIds: next));
  }
}
