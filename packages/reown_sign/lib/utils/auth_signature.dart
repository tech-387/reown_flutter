import 'package:reown_core/reown_core.dart';

import 'package:reown_sign/models/cacao_models.dart';
import 'package:reown_sign/models/session_auth_models.dart';
import 'package:reown_sign/models/basic_models.dart';
import 'package:reown_sign/utils/address_utils.dart';
import 'package:reown_sign/utils/recaps_utils.dart';

/// Checks a signature of an authenticated session message.
///
/// [type] is the signature type of the Cacao ([CacaoSignature.t]).
typedef AuthSignatureVerifier =
    Future<bool> Function({
      required String type,
      required String message,
      required String signature,
      required String address,
      required String chainId,
      required String projectId,
    });

class AuthSignature {
  /// Signature verification is not built in: the host supplies it. While this
  /// is null, [verifySignature] throws an [UnsupportedError].
  static AuthSignatureVerifier? verifier;

  // verifies CACAO signature
  // Used by the wallet after formatting the message
  static Future<bool> verifySignature(
    String address,
    String reconstructedMessage,
    CacaoSignature cacaoSignature,
    String chainId,
    String projectId,
  ) async {
    final verify = verifier;
    if (verify == null) {
      throw UnsupportedError('Signature verification is not available');
    }
    return verify(
      type: cacaoSignature.t,
      message: reconstructedMessage,
      signature: cacaoSignature.s,
      address: address,
      chainId: chainId,
      projectId: projectId,
    );
  }

  static Cacao buildAuthObject({
    required CacaoRequestPayload requestPayload,
    required CacaoSignature signature,
    required String iss,
  }) {
    if (!iss.contains('did:pkh:')) {
      iss = 'did:pkh:$iss';
    }
    final address = AddressUtils.getDidAddressAddress(iss)!;
    iss = iss.replaceAll(address, address.toEIP55());
    return Cacao(
      h: const CacaoHeader(t: CacaoHeader.CAIP122),
      p: CacaoPayload.fromRequestPayload(issuer: iss, payload: requestPayload),
      s: signature,
    );
  }

  static SessionAuthPayload populateAuthPayload({
    required SessionAuthPayload authPayload,
    required List<String> chains,
    required List<String> methods,
  }) {
    final statement = authPayload.statement ?? '';

    if (chains.isEmpty) return authPayload;

    final requested = authPayload.chains;
    final supported = chains;

    final approvedChains = supported
        .where((value) => requested.contains(value))
        .toList();
    if (approvedChains.isEmpty) {
      throw ReownSignError(code: -1, message: 'No supported chains');
    }

    final requestedRecaps = ReCapsUtils.getDecodedRecapFromResources(
      resources: authPayload.resources,
    );
    if (requestedRecaps == null) return authPayload;

    ReCapsUtils.isValidRecap(requestedRecaps);

    final resource = ReCapsUtils.getRecapResource(
      recap: requestedRecaps,
      resource: ProtocolTexts.text('s1'),
    );
    List<String> updatedResources = authPayload.resources ?? [];

    if (resource.isNotEmpty) {
      final actions = ReCapsUtils.getReCapActions(abilities: resource);
      final approvedActions = actions
          .where((value) => methods.contains(value))
          .toList();
      if (approvedActions.isEmpty) {
        throw ReownSignError(
          code: -1,
          message:
              'Supported methods don\'t satisfy the requested: $actions, '
              'supported: $methods',
        );
      }
      final formattedActions = ReCapsUtils.assignAbilityToActions(
        'request',
        approvedActions,
        limits: {'chains': approvedChains},
      );
      final updatedRecap = ReCapsUtils.addResourceToRecap(
        recap: requestedRecaps,
        resource: ProtocolTexts.text('s1'),
        actions: formattedActions,
      );
      // remove recap from resources as we will add the updated one
      updatedResources = List<String>.from((authPayload.resources ?? []))
        ..removeLast();
      updatedResources.add(ReCapsUtils.encodeRecap(updatedRecap));
    }
    //
    return SessionAuthPayload.fromJson(authPayload.toJson()).copyWith(
      statement: ReCapsUtils.buildRecapStatement(
        statement,
        ReCapsUtils.getRecapFromResources(resources: updatedResources),
      ),
      chains: approvedChains,
      resources: updatedResources.isNotEmpty ? updatedResources : null,
    );
  }

  static String getAddressFromMessage(String message) {
    try {
      final regexp = RegExp('0x[a-fA-F0-9]{40}');
      final matches = regexp.allMatches(message);
      for (final Match m in matches) {
        return m[0]!;
      }
      return '';
    } catch (_) {}
    return '';
  }

  static String getChainIdFromMessage(String message) {
    try {
      const pattern = 'Chain ID: ';
      final regexp = RegExp('$pattern(?<temp1>\\d+)');
      final matches = regexp.allMatches(message);
      for (final Match m in matches) {
        return m[0]!.toString().replaceAll(pattern, '');
      }
    } catch (_) {}
    return '';
  }
}
