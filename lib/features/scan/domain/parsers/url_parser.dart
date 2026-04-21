class UrlParser {
  static String? normalize(String rawValue) {
    final value = rawValue.trim();

    if (value.isEmpty || value.contains(RegExp(r'\s'))) {
      return null;
    }

    final uri = Uri.tryParse(value);

    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return value;
    }

    if (uri != null && uri.hasScheme) {
      return null;
    }

    final domainPattern = RegExp(
      r'^(?:www\.)?(?:[a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}(?::\d{2,5})?(?:/[^\s]*)?$',
    );

    if (!domainPattern.hasMatch(value)) {
      return null;
    }

    return 'https://$value';
  }
}
