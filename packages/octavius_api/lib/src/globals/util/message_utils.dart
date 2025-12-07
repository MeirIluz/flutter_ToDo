import 'dart:typed_data';

import 'package:octavius_message_api/src/globals/constants/constants.dart';

import '../enums/placement_enums.dart';

class MessageUtils {
  static void fillGenericByteData(int address, int opcode, ByteBuffer buffer) {
    buffer.asByteData()
      ..setUint8(UniversalPlacements.startByte.idx, OctaviusConstants.startByte)
      ..setUint8(UniversalPlacements.address.idx, address)
      ..setUint8(UniversalPlacements.opcode.idx, opcode);
  }

  static ByteBuffer getGenericBuffer() {
    return Uint8List(BackEndConstants.messageDataLength).buffer;
  }

  static int getCrc(Uint8List messageData) {
    return _flipUint16Endian(_calculateCrc(messageData));
  }

  static void writeByteToIndex(
      ByteBuffer buffer, IMessagePlacement messagePlacement, int value) {
    ByteData messageBytes = buffer.asByteData();
    int byteIndex = messagePlacement.idx;
    switch (messagePlacement.size) {
      case 8:
        messageBytes.setUint8(byteIndex, value);
        break;
      case 16:
        messageBytes.setInt16(byteIndex, value, Endian.little);
        break;
      case 32:
        messageBytes.setInt32(byteIndex, value, Endian.little);
        break;
      case 64:
        messageBytes.setInt64(byteIndex, value, Endian.little);
        break;
      default:
        throw BackEndConstants.invalidPlacementSizeError;
    }
  }

  static int getByteFromIndex(
      Uint8List messageData, IMessagePlacement messagePlacement) {
    ByteData messageBytes = messageData.buffer.asByteData();
    int byteIndex = messagePlacement.idx;
    switch (messagePlacement.size) {
      case 8:
        return messageBytes.getUint8(byteIndex);
      case 16:
        return messageBytes.getInt16(byteIndex, Endian.little);
      case 32:
        return messageBytes.getInt32(byteIndex, Endian.little);
      case 64:
        return messageBytes.getInt64(byteIndex, Endian.little);
      default:
        throw BackEndConstants.invalidPlacementSizeError;
    }
  }

  static int getUint8Lsb(int uint8Value) {
    return uint8Value & 0x0F;
  }

  static int getUint8Msb(int uint8Value) {
    return uint8Value >> 4;
  }

  static int mergeUint8(int msb, int lsb) {
    return (msb << 4) | lsb;
  }

  static int _flipUint16Endian(int uint16Value) {
    return ((uint16Value << 8) & 0xFFFF) | (uint16Value >> 8);
  }

  static int _calculateCrc(Uint8List messageData) {
    int crc = 0xFFFF;
    int polynomial = 0x1021;

    for (int i = 0; i < messageData.length - 2; i++) {
      crc ^= (messageData[i] << 8);

      for (int j = 0; j < 8; j++) {
        if ((crc & 0x8000) != 0) {
          crc = (crc << 1) ^ polynomial;
        } else {
          crc = crc << 1;
        }
      }
    }
    int finalResult = crc & 0xFFFF;
    return finalResult;
  }

}
