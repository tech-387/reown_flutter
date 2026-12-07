import 'package:reown_core/models/json_rpc_models.dart';
import 'package:reown_core/models/link_mode_models.dart';
import 'package:reown_core/utils/constants.dart';
import 'package:reown_core/utils/protocol_texts.dart';

class MethodConstants {
  static String get WC_PAIRING_PING => ProtocolTexts.text('c13');
  static String get WC_PAIRING_DELETE => ProtocolTexts.text('c14');
  static const UNREGISTERED_METHOD = 'unregistered_method';

  static String get WC_SESSION_PROPOSE => ProtocolTexts.text('c15');
  static String get WC_SESSION_SETTLE => ProtocolTexts.text('c16');
  static String get WC_SESSION_UPDATE => ProtocolTexts.text('c17');
  static String get WC_SESSION_EXTEND => ProtocolTexts.text('c18');
  static String get WC_SESSION_REQUEST => ProtocolTexts.text('c19');
  static String get WC_SESSION_EVENT => ProtocolTexts.text('c20');
  static String get WC_SESSION_DELETE => ProtocolTexts.text('c21');
  static String get WC_SESSION_PING => ProtocolTexts.text('c22');
  static String get WC_SESSION_AUTHENTICATE => ProtocolTexts.text('c23');

  static final Map<String, Map<String, RpcOptions>> RPC_OPTS = {
    WC_PAIRING_PING: {
      'req': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1000),
      'res': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1001),
    },
    WC_PAIRING_DELETE: {
      'req': RpcOptions(
        ttl: ReownConstants.THIRTY_SECONDS,
        prompt: false,
        tag: 1002,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.THIRTY_SECONDS,
        prompt: false,
        tag: 1003,
      ),
    },
    UNREGISTERED_METHOD: {
      'req': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 0),
      'res': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 0),
    },
    WC_SESSION_PROPOSE: {
      'req': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: true,
        tag: 1100,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1101,
      ),
      'reject': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1120,
      ),
      'autoReject': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1121,
      ),
    },
    WC_SESSION_SETTLE: {
      'req': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1102,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1103,
      ),
    },
    WC_SESSION_UPDATE: {
      'req': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1104),
      'res': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1105),
    },
    WC_SESSION_EXTEND: {
      'req': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1106),
      'res': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1107),
    },
    WC_SESSION_REQUEST: {
      'req': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: true,
        tag: 1108,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1109,
      ),
    },
    WC_SESSION_EVENT: {
      'req': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: true,
        tag: 1110,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1111,
      ),
    },
    WC_SESSION_DELETE: {
      'req': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1112),
      'res': RpcOptions(ttl: ReownConstants.ONE_DAY, prompt: false, tag: 1113),
    },
    WC_SESSION_PING: {
      'req': RpcOptions(
        ttl: ReownConstants.THIRTY_SECONDS,
        prompt: false,
        tag: 1114,
      ),
      'res': RpcOptions(
        ttl: ReownConstants.THIRTY_SECONDS,
        prompt: false,
        tag: 1115,
      ),
    },
    WC_SESSION_AUTHENTICATE: {
      'req': RpcOptions(ttl: ReownConstants.ONE_HOUR, prompt: false, tag: 1116),
      'res': RpcOptions(ttl: ReownConstants.ONE_HOUR, prompt: false, tag: 1117),
      'reject': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1118,
      ),
      'autoReject': RpcOptions(
        ttl: ReownConstants.FIVE_MINUTES,
        prompt: false,
        tag: 1119,
      ),
    },
  };

  // LINK MODE related methods, only meant to be used with Events SDK
  static String get WC_SESSION_AUTHENTICATE_LINK_MODE =>
      ProtocolTexts.text('c24');
  static String get WC_SESSION_REQUEST_LINK_MODE => ProtocolTexts.text('c25');

  static final Map<String, Map<String, LinkModeOptions>> LM_OPTS = {
    WC_SESSION_AUTHENTICATE_LINK_MODE: {
      'req': LinkModeOptions(tag: 1122),
      'res': LinkModeOptions(tag: 1123),
      'reject': LinkModeOptions(tag: 1124),
    },
    WC_SESSION_REQUEST_LINK_MODE: {
      'req': LinkModeOptions(tag: 1125),
      'res': LinkModeOptions(tag: 1126),
    },
  };
}
