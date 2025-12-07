import 'dart:typed_data';

import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';
import 'package:octavius_message_api/src/infastructure/interfaces/i_message.dart';

class MessageBase implements IMessage {
  late int _crc = 0x00;
  final ByteBuffer _buffer = MessageUtils.getGenericBuffer();
  final int _opcode;
  final int _address;

  MessageBase({required int address, required int opcode})
      : _address = address,
        _opcode = opcode;

  @override
  int get address => _address;

  @override
  int get opcode => _opcode;

  @override
  ByteBuffer get buffer => _buffer;

  @override
  int get startByte {
    return OctaviusConstants.startByte;
  }

  @override
  int get signature => _crc;

  @override
  bool isAuthentic() {
    Uint8List messageData = Uint8List.fromList(_buffer.asUint8List());
    int crcStart = UniversalPlacements.crcStart.idx;
    int crcEnd = UniversalPlacements.crcEnd.idx + 1;
    messageData.fillRange(crcStart, crcEnd, 0);
    int crcValue = MessageUtils.getCrc(messageData);
    return _crc == crcValue;
  }

  @override
  void initSignature() {
    ByteData messageByteData = _buffer.asByteData();
    int currentCrc =
        messageByteData.getUint16(UniversalPlacements.crcStart.idx);
    if (_crc != currentCrc) {
      _crc = currentCrc;
      return;
    }
    int crcValue = MessageUtils.getCrc(_buffer.asUint8List());
    messageByteData.setUint16(UniversalPlacements.crcStart.idx, crcValue);
    _crc = crcValue;
  }

  @override
  void setMessageByteValue(
      IMessagePlacement messagePlacement, int newMessageValue) {
    MessageUtils.writeByteToIndex(buffer, messagePlacement, newMessageValue);
    initSignature();
  }

  @override
  int getMessageByteValue(
      Uint8List messageData, IMessagePlacement messagePlacement) {
    return MessageUtils.getByteFromIndex(messageData, messagePlacement);
  }
}
