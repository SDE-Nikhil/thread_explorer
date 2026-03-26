import 'package:timeago/timeago.dart' as timeago;

/// Registers non-English messages for [timeago] (call once at startup).
void registerTimeagoLocales() {
  timeago.setLocaleMessages('es', timeago.EsMessages());
  timeago.setLocaleMessages('hi', timeago.HiMessages());
}
