import 'package:reown_core/reown_core.dart';

class StringConstants {
  static const AUTH_REQUEST_EXPIRY_MIN = ReownConstants.FIVE_MINUTES;
  static const AUTH_REQUEST_EXPIRY_MAX = ReownConstants.SEVEN_DAYS;

  static String get AUTH_PROTOCOL => ReownConstants.CORE_PROTOCOL;
  static const AUTH_VERSION = 1.5;
  static const AUTH_CONTEXT = 'auth';
  static String get AUTH_STORAGE_PREFIX =>
      '$AUTH_PROTOCOL@$AUTH_VERSION:$AUTH_CONTEXT:';

  static const AUTH_CLIENT_PUBLIC_KEY_NAME = 'PUB_KEY';

  static String get OCAUTH_CLIENT_PUBLIC_KEY_NAME =>
      '$AUTH_STORAGE_PREFIX:$AUTH_CLIENT_PUBLIC_KEY_NAME';
}
