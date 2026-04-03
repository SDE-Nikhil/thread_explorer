import '../entities/story_search_hit.dart';
import '../repositories/thread_repository.dart';

class SearchStoriesUseCase {
  SearchStoriesUseCase(this._repository);

  final ThreadRepository _repository;

  Future<List<StorySearchHit>> call(String query, int page) {
    return _repository.searchStories(query, page);
  }
}
