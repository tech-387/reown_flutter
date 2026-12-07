import 'package:reown_core/reown_core.dart';
import 'package:reown_sign/models/basic_models.dart';

extension ReownSignErrorExtension on ReownCoreError {
  ReownSignError toSignError() =>
      ReownSignError(code: code, message: message, data: data);
}

extension UriExtension on String {
  Uri get toLinkMode => Uri.parse(Uri.decodeFull(this));
}

extension HexStringExtension on String? {
  int? toIntFromHex() {
    if (this != null) {
      final hexValue = this!.replaceFirst('0x', '');
      return int.parse(hexValue, radix: 16);
    }
    return null;
  }

  int? toInt() {
    if (this != null) {
      return int.tryParse(this!);
    }
    return null;
  }
}
