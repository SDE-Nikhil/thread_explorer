import '../constants/network_constants.dart';

/// Builds canonical URIs for the Algolia HN items API.
///
/// Always use [item] for `GET …/items/{id}`. Do **not** build URLs with
/// [Uri.resolve] on `…/items` without a trailing slash — that replaces the
/// `items` segment and yields `…/v1/{id}` (404).
abstract final class HnApiEndpoints {
  static Uri item(int id) {
    return Uri(
      scheme: NetworkConstants.hnAlgoliaScheme,
      host: NetworkConstants.hnAlgoliaHost,
      path:
          '${NetworkConstants.hnApiVersionPrefix}/${NetworkConstants.hnItemsPathSegment}/$id',
    );
  }
}
