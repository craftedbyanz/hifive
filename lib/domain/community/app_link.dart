import 'shared_deck.dart';

/// What a link into the app opens.
enum AppLinkKind {
  /// A shared deck, previewed before it is added.
  deck,

  /// A study group or class, joined by its code.
  circle,

  /// Today's review, from the home screen widget; it has no code.
  today,
}

/// A link into the app: `hifive://deck/<code>` or `hifive://circle/<code>`,
/// from the "Mở trong hifive" button of a shared page, or the page links
/// themselves (`…/s/<code>` for a deck, `…/c/<code>` for a circle); and
/// `hifive://today` from the home screen widget.
typedef AppLink = ({AppLinkKind kind, String code});

/// The link in [url], or null when it isn't one hifive opens.
AppLink? appLinkIn(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null) return null;
  if (uri.scheme == 'hifive' && uri.host == 'today') {
    return (kind: AppLinkKind.today, code: '');
  }
  final String what, raw;
  if (uri.scheme == 'hifive') {
    // hifive://deck/ABC234: the host is the kind, the path the code.
    what = uri.host;
    raw = uri.pathSegments.firstOrNull ?? '';
  } else if (uri.scheme == 'https' && uri.pathSegments.length == 2) {
    what = switch (uri.pathSegments.first) {
      's' => 'deck',
      'c' => 'circle',
      _ => '',
    };
    raw = uri.pathSegments.last;
  } else {
    return null;
  }
  final kind = switch (what) {
    'deck' => AppLinkKind.deck,
    'circle' => AppLinkKind.circle,
    _ => null,
  };
  final code = shareCodeIn(raw);
  if (kind == null || code == null) return null;
  return (kind: kind, code: code);
}
