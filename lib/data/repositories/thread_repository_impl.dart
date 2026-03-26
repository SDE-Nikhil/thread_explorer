import '../../domain/entities/comment_node.dart';
import '../../domain/repositories/thread_repository.dart';
import '../datasources/hn_remote_datasource.dart';
import '../mappers/hn_thread_mapper.dart';

class ThreadRepositoryImpl implements ThreadRepository {
  ThreadRepositoryImpl({required HnRemoteDataSource remote}) : _remote = remote;

  final HnRemoteDataSource _remote;

  @override
  Future<LoadedThread> loadThread(int itemId) async {
    final dto = await _remote.fetchItem(itemId);
    return mapItemToLoadedThread(dto, itemId);
  }
}
