import '../../domain/entities/comment_node.dart';
import '../../domain/entities/hn_item_type.dart';
import '../dtos/hn_item_dto.dart';

HnItemType _mapType(String type) {
  switch (type) {
    case 'story':
      return HnItemType.story;
    case 'comment':
      return HnItemType.comment;
    case 'job':
      return HnItemType.job;
    case 'poll':
      return HnItemType.poll;
    default:
      return HnItemType.other;
  }
}

DateTime _parseCreatedAt(HnItemDto dto) {
  final seconds = dto.createdAtI;
  if (seconds != null) {
    return DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true)
        .toLocal();
  }
  final s = dto.createdAt;
  if (s != null && s.isNotEmpty) {
    final parsed = DateTime.tryParse(s);
    if (parsed != null) {
      return parsed.toLocal();
    }
  }
  return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true).toLocal();
}

bool _isCommentNode(HnItemDto dto) {
  return dto.type == 'comment';
}

CommentNode mapDtoToComment(HnItemDto dto) {
  final kids = dto.children ?? const <HnItemDto>[];
  final commentChildren = kids.where(_isCommentNode).map(mapDtoToComment).toList();

  return CommentNode(
    id: dto.id,
    author: dto.author,
    htmlBody: dto.text,
    createdAt: _parseCreatedAt(dto),
    isDead: dto.dead ?? false,
    isDeleted: dto.deleted ?? false,
    children: commentChildren,
  );
}

/// Maps API root DTO to [LoadedThread] for the UI/use case layer.
LoadedThread mapItemToLoadedThread(HnItemDto dto, int requestedId) {
  final rootType = _mapType(dto.type);

  if (rootType == HnItemType.comment || rootType == HnItemType.other) {
    if (_isCommentNode(dto)) {
      return LoadedThread(
        requestedId: requestedId,
        rootType: HnItemType.comment,
        rootTitle: null,
        rootUrl: null,
        rootAuthor: dto.author,
        topLevelComments: [mapDtoToComment(dto)],
      );
    }
  }

  if (rootType == HnItemType.story ||
      rootType == HnItemType.job ||
      rootType == HnItemType.poll) {
    final kids = dto.children ?? const <HnItemDto>[];
    final top = kids.where(_isCommentNode).map(mapDtoToComment).toList();
    return LoadedThread(
      requestedId: requestedId,
      rootType: rootType,
      rootTitle: dto.title,
      rootUrl: dto.url,
      rootAuthor: dto.author,
      topLevelComments: top,
    );
  }

  final fallbackKids = dto.children ?? const <HnItemDto>[];
  final topFallback =
      fallbackKids.where(_isCommentNode).map(mapDtoToComment).toList();
  return LoadedThread(
    requestedId: requestedId,
    rootType: rootType,
    rootTitle: dto.title,
    rootUrl: dto.url,
    rootAuthor: dto.author,
    topLevelComments: topFallback,
  );
}
