import '../entities/comment_node.dart';
import '../entities/story_search_hit.dart';

abstract class ThreadRepository {
  Future<LoadedThread> loadThread(int itemId);
  Future<List<StorySearchHit>> searchStories(String query, int page);
}
