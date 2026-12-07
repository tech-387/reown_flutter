import 'package:flutter/foundation.dart' show visibleForTesting;

/// Protocol names, method names and addresses that the host app supplies at
/// runtime, so that they are not string literals in this package.
///
/// The host calls [install] once, before it creates a core or sign client.
abstract final class ProtocolTexts {
  static Map<String, Object?> _values = const {};

  /// Every key [install] has to provide.
  static const requiredKeys = <String>[
    'c1',
    'c2',
    'c3',
    'c4',
    'c5',
    'c6',
    'c7',
    'c8',
    'c9',
    'c10',
    'c11',
    'c12',
    'c13',
    'c14',
    'c15',
    'c16',
    'c17',
    'c18',
    'c19',
    'c20',
    'c21',
    'c22',
    'c23',
    'c24',
    'c25',
    'c26',
    'c27',
    'c28',
    'c29',
    'c30',
    'c31',
    'c32',
    'c33',
    'c34',
    'c35',
    'c36',
    's1',
    's2',
    's3',
    's4',
  ];

  static bool get isInstalled => _values.isNotEmpty;

  /// Forgets the installed texts. Only meant for tests.
  @visibleForTesting
  static void reset() => _values = const {};

  /// Throws a [StateError] naming the missing keys.
  static void install(Map<String, Object?> values) {
    final missing = [
      for (final key in requiredKeys)
        if (values[key] == null) key,
    ];
    if (missing.isNotEmpty) {
      throw StateError('Missing texts: ${missing.join(', ')}');
    }
    _values = Map<String, Object?>.unmodifiable(values);
  }

  /// The text of [key]; throws a [StateError] when nothing is installed.
  static String text(String key) {
    final value = _value(key);
    if (value is! String) {
      throw StateError('Text $key is not a string');
    }
    return value;
  }

  /// The list of texts of [key].
  static List<String> list(String key) {
    final value = _value(key);
    if (value is! List) {
      throw StateError('Text $key is not a list');
    }
    return List<String>.unmodifiable(value.map((e) => e as String));
  }

  static Object _value(String key) {
    if (_values.isEmpty) {
      throw StateError('Texts are not installed');
    }
    final value = _values[key];
    if (value == null) {
      throw StateError('Missing text: $key');
    }
    return value;
  }
}
