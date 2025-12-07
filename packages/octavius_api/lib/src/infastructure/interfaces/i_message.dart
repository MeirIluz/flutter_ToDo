import 'dart:typed_data';

import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';

abstract class IMessage {
  int get startByte;
  int get address;
  int get opcode;
  ByteBuffer get buffer;
  int get signature;
  bool isAuthentic();
  void initSignature();
  void setMessageByteValue(
      IMessagePlacement messagePlacement, int newMessageValue);
  void getMessageByteValue(
      Uint8List messageData, IMessagePlacement messagePlacement);
}
