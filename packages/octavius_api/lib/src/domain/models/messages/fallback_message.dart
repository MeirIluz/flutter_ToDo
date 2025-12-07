import 'package:octavius_message_api/src/globals/constants/constants.dart';

import '../base_messages/message_base.dart';

class FallBackMessage extends MessageBase {
  final String error;

  FallBackMessage({required this.error})
      : super(
            address: BackEndConstants.fallBackMessageAddress,
            opcode: BackEndConstants.fallBackMessageOpcode);

  @override
  String toString() {
    return "${BackEndConstants.fallBackMessageDescription}: $error";
  }
}
