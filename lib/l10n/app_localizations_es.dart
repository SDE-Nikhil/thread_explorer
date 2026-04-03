// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Explorador de hilos HN';

  @override
  String threadScreenTitle(int itemId) {
    return 'Explorador de hilos HN (ID: $itemId)';
  }

  @override
  String promptIntro(int defaultId, int exampleId) {
    return 'Introduce un id numérico (historia o comentario) o una búsqueda como en Hacker News. Prueba $defaultId para un hilo largo o $exampleId para un hilo anclado en un comentario.';
  }

  @override
  String get fieldItemIdLabel => 'Buscar o id del ítem';

  @override
  String searchResultsTitle(String query) {
    return 'Resultados: «$query»';
  }

  @override
  String get searchNoResults =>
      'No hay historias ni comentarios que coincidan.';

  @override
  String get searchCouldNotLoad =>
      'No se pudieron cargar los resultados de búsqueda.';

  @override
  String get validationEnterId => 'Introduce un id';

  @override
  String get validationPositiveInteger => 'Introduce un entero positivo';

  @override
  String get openThread => 'Abrir hilo';

  @override
  String get errorCouldNotLoad => 'No se pudo cargar el hilo';

  @override
  String get retry => 'Reintentar';

  @override
  String get noCommentsInThread => 'No hay comentarios en este hilo.';

  @override
  String get topLevelComment => 'Comentario de nivel superior';

  @override
  String get directReplyPrefix => 'Respuesta directa a ';

  @override
  String get parentCommentFallback => 'comentario padre';

  @override
  String get deletedLabel => '[eliminado]';

  @override
  String get tooltipExpandReplies => 'Mostrar respuestas';

  @override
  String get tooltipCollapseReplies => 'Ocultar respuestas';

  @override
  String get tooltipNoNestedReplies => 'Sin respuestas anidadas';

  @override
  String depthLabel(int depth) {
    return 'Profundidad $depth';
  }

  @override
  String nestedRepliesHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas anidadas ocultas — toca para mostrar',
      one: '$count respuesta anidada oculta — toca para mostrar',
    );
    return '$_temp0';
  }

  @override
  String directRepliesBelow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas directas debajo — toca la fila para ocultar',
      one: '$count respuesta directa debajo — toca la fila para ocultar',
    );
    return '$_temp0';
  }

  @override
  String get languageMenu => 'Idioma';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageHindi => 'हिन्दी';
}
