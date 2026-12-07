import 'package:reown_core/reown_core.dart';

class AddressUtils {
  static List<String> _getDidAddressSegments(String iss) {
    return iss.split(':');
  }

  static String? getDidAddressAddress(String iss) {
    final segments = _getDidAddressSegments(iss);
    if (segments.isNotEmpty) {
      return segments.last;
    }
    return null;
  }

  static String? getDidAddressChainId(String iss) {
    final segments = _getDidAddressSegments(iss);
    if (segments.isNotEmpty) {
      return segments[3];
    }
    return null;
  }

  static String? getDidAddressNamespace(String iss) {
    final segments = _getDidAddressSegments(iss);
    if (segments.isNotEmpty) {
      if (iss.contains('did:pkh:')) {
        return segments.length > 2 ? segments[2] : null;
      }
      return segments[0];
    }
    return null;
  }

  /// Display names by namespace. The table holds them as one text,
  /// `namespace=Name,namespace=Name`.
  static final Map<String, String> _NAMESPACE_DISPLAY_NAMES = {
    for (final pair in ProtocolTexts.text('s2').split(','))
      pair.substring(0, pair.indexOf('=')): pair.substring(
        pair.indexOf('=') + 1,
      ),
  };

  static String getNamespaceNameFromNamespace(String? namespace) {
    if (namespace == null) return '';
    final displayName = _NAMESPACE_DISPLAY_NAMES[namespace];
    return displayName ?? namespace;
  }
}

extension AddressUtilsExtension on String {
  String toEIP55() {
    return this;
    // return EthereumAddress.fromHex(this).hexEip55;
  }
}
