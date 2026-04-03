import '../../domain/entities/comment_node.dart';
import '../../domain/entities/story_search_hit.dart';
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

  @override
  Future<List<StorySearchHit>> searchStories(String query, int page) async {
    final json = await _remote.searchStories(query, page);
    final rawHits = json['hits'];
    if (rawHits is! List) {
      return [];
    }

    final out = <StorySearchHit>[];
    for (final raw in rawHits) {
      if (raw is! Map) {
        continue;
      }
      final e = Map<String, dynamic>.from(raw);
      final objectId = int.tryParse(e['objectID']?.toString() ?? '') ?? 0;
      final storyIdRaw = e['story_id'];
      final storyId = storyIdRaw is num
          ? storyIdRaw.toInt()
          : int.tryParse(storyIdRaw?.toString() ?? '');
      final threadId = storyId ?? objectId;
      if (threadId == 0) {
        continue;
      }

      final title = (e['title'] as String?)?.trim();
      final storyTitle = (e['story_title'] as String?)?.trim();
      final headline = (title != null && title.isNotEmpty)
          ? title
          : (storyTitle ?? 'Story $threadId');

      final author = (e['author'] as String?)?.trim();
      final points = e['points'];
      final numComments = e['num_comments'];

      String? subtitle;
      if (title != null && title.isNotEmpty) {
        final bits = <String>[];
        if (points is num && points.toInt() > 0) {
          bits.add('${points.toInt()} pts');
        }
        if (numComments is num) {
          bits.add('${numComments.toInt()} comments');
        }
        if (author != null && author.isNotEmpty) {
          bits.add(author);
        }
        subtitle = bits.isEmpty ? null : bits.join(' · ');
      } else if (author != null && author.isNotEmpty) {
        subtitle = 'Comment · $author';
      }

      out.add(
        StorySearchHit(
          threadId: threadId,
          title: headline,
          subtitle: subtitle,
        ),
      );
    }
    return out;
  }
}
