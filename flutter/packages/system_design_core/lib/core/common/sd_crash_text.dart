/// The text of an error that is safe to send to a crash service: what failed, without what the user typed.
abstract final class SDCrashText {
  static const int maxLength = 500;

  /// A database error prints its statement and the values bound to it, which are the user's own records.
  static final RegExp _statement = RegExp(r'\s*(Causing statement|,?\s*parameters:)', caseSensitive: false);
  static final RegExp _email = RegExp(r'[\w.+-]+@[\w-]+(\.[\w-]+)+');

  static String of(Object error) {
    // Its toString quotes the text that did not parse.
    if (error is FormatException) return 'FormatException: ${_clean(error.message)}';

    final String text = _clean(error.toString());

    return text.isEmpty ? '${error.runtimeType}' : text;
  }

  static String _clean(String text) {
    final int cut = text.indexOf(_statement);
    final String kept = (cut < 0 ? text : text.substring(0, cut)).replaceAll(_email, '<email>').trim();

    return kept.length <= maxLength ? kept : kept.substring(0, maxLength);
  }
}
