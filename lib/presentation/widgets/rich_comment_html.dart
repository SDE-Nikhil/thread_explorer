import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:url_launcher/url_launcher.dart';

/// Renders HN comment HTML: links, italics/emphasis, inline and block code.
class RichCommentHtml extends StatelessWidget {
  const RichCommentHtml({super.key, required this.html});

  final String html;

  Future<void> _openLink(String? url) async {
    if (url == null || url.isEmpty) {
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return;
    }
    final ok = await canLaunchUrl(uri);
    if (ok) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.textTheme.bodyMedium ?? const TextStyle(fontSize: 14);

    return Html(
      data: html,
      shrinkWrap: true,
      onLinkTap: (url, attributes, element) => _openLink(url),
      style: {
        'html': Style(margin: Margins.zero, padding: HtmlPaddings.zero),
        'body': Style(
          margin: Margins.zero,
          padding: HtmlPaddings.zero,
          fontSize: FontSize(base.fontSize ?? 14),
          color: base.color,
        ),
        'p': Style(
          margin: Margins.only(bottom: 6),
          display: Display.block,
        ),
        'a': Style(
          color: theme.colorScheme.primary,
          textDecoration: TextDecoration.underline,
        ),
        'i': Style(fontStyle: FontStyle.italic),
        'em': Style(fontStyle: FontStyle.italic),
        'code': Style(
          fontFamily: 'monospace',
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          padding: HtmlPaddings.symmetric(horizontal: 4, vertical: 2),
        ),
        'pre': Style(
          fontFamily: 'monospace',
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          padding: HtmlPaddings.all(8),
          display: Display.block,
          whiteSpace: WhiteSpace.pre,
        ),
      },
    );
  }
}
