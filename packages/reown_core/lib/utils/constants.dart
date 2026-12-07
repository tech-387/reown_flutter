import 'package:reown_core/utils/protocol_texts.dart';

class ReownConstants {
  static String get CORE_PROTOCOL => ProtocolTexts.text('c1');
  static const CORE_VERSION = 2;
  static const CORE_CONTEXT = 'core';

  static String get CORE_STORAGE_PREFIX =>
      '$CORE_PROTOCOL@$CORE_VERSION:$CORE_CONTEXT:';

  static String get DEFAULT_RELAY_URL => ProtocolTexts.text('c2');
  static String get DEFAULT_PUSH_URL => ProtocolTexts.text('c3');
  static String get VERIFY_SERVER => ProtocolTexts.text('c4');
  static String get EVENTS_SERVER => ProtocolTexts.text('c5');
  static List<String> get TRUSTED_VERIFY_URLS => [VERIFY_SERVER];

  static String get RELAYER_DEFAULT_PROTOCOL => ProtocolTexts.text('c6');
  static String get RELAYER_WC_PROTOCOL => CORE_PROTOCOL;

  static const THIRTY_SECONDS = 30;
  static const ONE_MINUTE = 60;
  static const FIVE_MINUTES = ONE_MINUTE * 5;
  static const THIRTY_MINUTES = ONE_MINUTE * 30;
  static const ONE_HOUR = ONE_MINUTE * 60;
  static const ONE_DAY = ONE_MINUTE * 24 * 60;
  static const SEVEN_DAYS = ONE_DAY * 7;
  static const THIRTY_DAYS = ONE_DAY * 30;

  static const SESSION_REQUEST_EXPIRY_BOUNDARIES = (
    ReownConstants.FIVE_MINUTES,
    ReownConstants.SEVEN_DAYS,
  );
}

class StoreVersions {
  // Core
  static const CONTEXT_KEYCHAIN = 'keychain';
  static const VERSION_KEYCHAIN = '0.3';
  static const CONTEXT_JSON_RPC_HISTORY = 'jsonRpcHistory';
  static const VERSION_JSON_RPC_HISTORY = '1.0';
  static const CONTEXT_PAIRINGS = 'pairings';
  static const VERSION_PAIRINGS = '1.0';
  static const CONTEXT_EXPIRER = 'expirer';
  static const VERSION_EXPIRER = '0.3';
  static const CONTEXT_MESSAGE_TRACKER = 'messageTracker';
  static const VERSION_MESSAGE_TRACKER = '1.0';
  static const CONTEXT_EVENTS_TRACKER = 'eventsTracker';
  static const VERSION_EVENTS_TRACKER = '1.0';
  static const CONTEXT_VERIFY = 'eventsTracker';
  static const VERSION_VERIFY = '2.0';
  static const CONTEXT_TOPIC_MAP = 'topicMap';
  static const VERSION_TOPIC_MAP = '1.0';
  static const CONTEXT_TOPIC_TO_RECEIVER_PUBLIC_KEY =
      'topicToReceiverPublicKey';
  static const VERSION_TOPIC_TO_RECEIVER_PUBLIC_KEY = '1.1';
  static const CONTEXT_LINKMODE = 'linkMode';
  static const VERSION_LINKMODE = '1.0';

  // Sign
  static String get CONTEXT_PROPOSALS => ProtocolTexts.text('c7');
  static const VERSION_PROPOSALS = '1.1';
  static const CONTEXT_SESSIONS = 'sessions';
  static const VERSION_SESSIONS = '1.1';
  static const CONTEXT_PENDING_REQUESTS = 'pendingRequests';
  static const VERSION_PENDING_REQUESTS = '1.0';

  // Auth
  static const CONTEXT_AUTH_KEYS = 'authKeys';
  static const VERSION_AUTH_KEYS = '2.0';
  static const CONTEXT_PAIRING_TOPICS = 'authPairingTopics';
  static const VERSION_PAIRING_TOPICS = '2.0';
  static const CONTEXT_AUTH_REQUESTS = 'authRequests';
  static const VERSION_AUTH_REQUESTS = '2.0';
  static const CONTEXT_COMPLETE_REQUESTS = 'completeRequests';
  static const VERSION_COMPLETE_REQUESTS = '2.1';
}

class MethodsConstants {
  static String get walletSwitchEthChain => ProtocolTexts.text('c8');
  static String get walletAddEthChain => ProtocolTexts.text('c9');
  static String get ethSendTransaction => ProtocolTexts.text('c10');
  static String get personalSign => ProtocolTexts.text('c11');
  static List<String> get requiredMethods => [ethSendTransaction, personalSign];
  static List<String> get optionalMethods => ProtocolTexts.list('c12');
  static List<String> get allMethods => [
    ...requiredMethods,
    ...optionalMethods,
  ];
}

class EventsConstants {
  static const chainChanged = 'chainChanged';
  static const accountsChanged = 'accountsChanged';
  static const requiredEvents = [chainChanged, accountsChanged];
  static const optionalEvents = ['message', 'disconnect', 'connect'];
  static const allEvents = [...requiredEvents, ...optionalEvents];
}
