import 'dart:typed_data';

import '../../../octavius_message_api.dart';

abstract class IMessageBuilder {
  IMessage buildMessage({required Uint8List messageData});
}