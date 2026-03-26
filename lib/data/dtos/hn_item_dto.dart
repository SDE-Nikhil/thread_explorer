/// Data transfer object for `GET https://hn.algolia.com/api/v1/items/{id}`.
/// Parsing uses [Map<String, dynamic>] only in the data layer.
class HnItemDto {
  const HnItemDto({
    required this.id,
    required this.type,
    this.author,
    this.text,
    this.title,
    this.url,
    this.createdAt,
    this.createdAtI,
    this.children,
    this.dead,
    this.deleted,
  });

  final int id;
  final String type;
  final String? author;
  final String? text;
  final String? title;
  final String? url;
  final String? createdAt;
  final int? createdAtI;
  final List<HnItemDto>? children;
  final bool? dead;
  final bool? deleted;

  factory HnItemDto.fromJson(Map<String, dynamic> json) {
    final rawChildren = json['children'] as List<dynamic>?;
    return HnItemDto(
      id: json['id'] as int,
      type: json['type'] as String? ?? 'other',
      author: json['author'] as String?,
      text: json['text'] as String?,
      title: json['title'] as String?,
      url: json['url'] as String?,
      createdAt: json['created_at'] as String?,
      createdAtI: json['created_at_i'] as int?,
      dead: json['dead'] as bool?,
      deleted: json['deleted'] as bool?,
      children: rawChildren
          ?.whereType<Map<String, dynamic>>()
          .map(HnItemDto.fromJson)
          .toList(),
    );
  }
}
