/// Algolia-hosted Hacker News API — host and path segments only (no IDs).
abstract final class NetworkConstants {
  static const String hnAlgoliaScheme = 'https';
  static const String hnAlgoliaHost = 'hn.algolia.com';

  /// Path prefix for JSON API (no trailing slash).
  static const String hnApiVersionPrefix = '/api/v1';

  /// Collection segment for a single item tree (`/items/{id}`).
  static const String hnItemsPathSegment = 'items';

  /// Public documentation index.
  static final Uri hnAlgoliaDocsUri = Uri.parse('https://hn.algolia.com/api/');
}
