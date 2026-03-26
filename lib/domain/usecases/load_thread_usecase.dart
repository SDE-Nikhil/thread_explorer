import '../entities/comment_node.dart';
import '../repositories/thread_repository.dart';

class LoadThreadUseCase {
  const LoadThreadUseCase(this._repository);

  final ThreadRepository _repository;

  Future<LoadedThread> call(int itemId) => _repository.loadThread(itemId);
}
