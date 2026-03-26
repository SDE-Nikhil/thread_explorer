import '../entities/comment_node.dart';

abstract class ThreadRepository {
  Future<LoadedThread> loadThread(int itemId);
}
