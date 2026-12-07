import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:reown_core/reown_core.dart';

/// Quoted string literals of a Dart source, comments and directives removed.
Iterable<String> _literals(String source) sync* {
  final cleaned = source
      .replaceAll(RegExp(r'/\*.*?\*/', dotAll: true), '')
      .split('\n')
      .where((line) => !RegExp(r'^\s*(import|export|part)\b').hasMatch(line))
      .map((line) => line.replaceFirst(RegExp(r'(?<![:\w])//.*'), ''))
      .join('\n');
  final literal = RegExp(
    r"'(?:\\.|[^'\\\n])*'"
    r'|"(?:\\.|[^"\\\n])*"',
  );
  for (final match in literal.allMatches(cleaned)) {
    yield match.group(0)!;
  }
}

void main() {
  final table =
      jsonDecode(File('protocol_texts.json').readAsStringSync())
          as Map<String, Object?>;
  late Map<String, Object?> installed;

  setUp(() => installed = Map<String, Object?>.of(table));
  tearDown(() => ProtocolTexts.install(table));

  group('ProtocolTexts', () {
    test('requiredKeys equals the keys of the reference table', () {
      expect(
        ProtocolTexts.requiredKeys.toSet().length,
        ProtocolTexts.requiredKeys.length,
        reason: 'duplicate keys',
      );
      expect(ProtocolTexts.requiredKeys.toSet(), table.keys.toSet());
    });

    test('text and list throw before install', () {
      ProtocolTexts.reset();
      expect(ProtocolTexts.isInstalled, isFalse);
      expect(() => ProtocolTexts.text('c1'), throwsStateError);
      expect(() => ProtocolTexts.list('c12'), throwsStateError);
    });

    test('install throws on a missing key and names it', () {
      ProtocolTexts.reset();
      installed.remove('c2');
      expect(
        () => ProtocolTexts.install(installed),
        throwsA(
          isA<StateError>().having((e) => e.message, 'message', contains('c2')),
        ),
      );
      expect(ProtocolTexts.isInstalled, isFalse);
    });

    test('install makes texts available', () {
      ProtocolTexts.reset();
      ProtocolTexts.install(installed);
      expect(ProtocolTexts.isInstalled, isTrue);
      expect(ProtocolTexts.text('c1'), table['c1']);
      expect(ProtocolTexts.list('c12'), table['c12']);
      expect(() => ProtocolTexts.text('nope'), throwsStateError);
    });
  });

  group('lib sources', () {
    final forbidden = RegExp(
      r'wc_|walletconnect|reown-flutter|eip155',
      caseSensitive: false,
    );

    test('hold no protocol literal', () {
      final offenders = <String>[];
      for (final root in ['lib', '../reown_sign/lib']) {
        for (final entity in Directory(root).listSync(recursive: true)) {
          if (entity is! File || !entity.path.endsWith('.dart')) continue;
          for (final literal in _literals(entity.readAsStringSync())) {
            if (forbidden.hasMatch(literal)) {
              offenders.add('${entity.path}: $literal');
            }
          }
        }
      }
      expect(offenders, isEmpty);
    });
  });
}
