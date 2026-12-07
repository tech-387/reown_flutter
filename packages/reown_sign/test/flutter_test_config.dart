import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:reown_core/reown_core.dart';
import 'package:reown_core/verify/jwt_validation.dart';
import 'package:reown_core/verify/verify.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  final file = File('../reown_core/protocol_texts.json');
  ProtocolTexts.install(
    jsonDecode(file.readAsStringSync()) as Map<String, Object?>,
  );
  // Tests act as a wallet too, so v2 attestations are validated.
  Verify.attestationVerifier = JWTValidator.verifyAttestation;
  await testMain();
}
