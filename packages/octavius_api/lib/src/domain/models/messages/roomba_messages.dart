import 'dart:typed_data';
import 'package:octavius_message_api/src/domain/models/base_messages/atmel_pwm_message_base.dart';
import 'package:octavius_message_api/octavius_message_api.dart';
import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

// class RoombaRight1FireMessage extends MessageBase {
//   static const int _address = Addresses.pcToAtmel;
//   static const int _opcode = OpCodes.roombaRight1Fire;

//   RoombaRight1FireMessage.encode() : super(address: _address, opcode: _opcode) {
//     MessageUtils.fillGenericByteData(_address, _opcode, buffer);
//     initSignature();
//   }

//   RoombaRight1FireMessage.decode({required Uint8List messageData})
//       : super(address: _address, opcode: _opcode) {
//     buffer.asUint8List().setAll(0, messageData);
//     initSignature();
//   }
// }

// class RoombaRight2FireMessage extends MessageBase {
//   static const int _address = Addresses.pcToAtmel;
//   static const int _opcode = OpCodes.roombaRight2Fire;

//   RoombaRight2FireMessage.encode() : super(address: _address, opcode: _opcode) {
//     MessageUtils.fillGenericByteData(_address, _opcode, buffer);
//     initSignature();
//   }

//   RoombaRight2FireMessage.decode({required Uint8List messageData})
//       : super(address: _address, opcode: _opcode) {
//     buffer.asUint8List().setAll(0, messageData);
//     initSignature();
//   }
// }

// class RoombaLeft1FireMessage extends MessageBase {
//   static const int _address = Addresses.pcToAtmel;
//   static const int _opcode = OpCodes.roombaLeft1Fire;

//   RoombaLeft1FireMessage.encode() : super(address: _address, opcode: _opcode) {
//     MessageUtils.fillGenericByteData(_address, _opcode, buffer);
//     initSignature();
//   }

//   RoombaLeft1FireMessage.decode({required Uint8List messageData})
//       : super(address: _address, opcode: _opcode) {
//     buffer.asUint8List().setAll(0, messageData);
//     initSignature();
//   }
// }

// class RoombaLeft2FireMessage extends MessageBase {
//   static const int _address = Addresses.pcToAtmel;
//   static const int _opcode = OpCodes.roombaLeft2Fire;

//   RoombaLeft2FireMessage.encode() : super(address: _address, opcode: _opcode) {
//     MessageUtils.fillGenericByteData(_address, _opcode, buffer);
//     initSignature();
//   }

//   RoombaLeft2FireMessage.decode({required Uint8List messageData})
//       : super(address: _address, opcode: _opcode) {
//     buffer.asUint8List().setAll(0, messageData);
//     initSignature();
//   }
// }

// class RoombaFireAllMessage extends MessageBase {
//   static const int _address = Addresses.pcToAtmel;
//   static const int _opcode = OpCodes.roombaFireAll;

//   RoombaFireAllMessage.encode() : super(address: _address, opcode: _opcode) {
//     MessageUtils.fillGenericByteData(_address, _opcode, buffer);
//     initSignature();
//   }

//   RoombaFireAllMessage.decode({required Uint8List messageData})
//       : super(address: _address, opcode: _opcode) {
//     buffer.asUint8List().setAll(0, messageData);
//     initSignature();
//   }
// }

class RoombaRight1FireMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaRight1Fire;

  RoombaRight1FireMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaRight1FireMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

class RoombaRight2FireMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaRight2Fire;

  RoombaRight2FireMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaRight2FireMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

class RoombaLeft2FireMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaLeft2Fire;

  RoombaLeft2FireMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaLeft2FireMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

class RoombaLeft1FireMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaLeft1Fire;

  RoombaLeft1FireMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaLeft1FireMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

class RoombaFireAllMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaFireAll;

  RoombaFireAllMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaFireAllMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

//

class RoombaFireAllAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaFireAll;

  RoombaFireAllAckMessage.encode() : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaFireAllAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}

class RoombaRight1FireAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaRight1Fire;

  RoombaRight1FireAckMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaRight1FireAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}

class RoombaRight2FireAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaRight2Fire;

  RoombaRight2FireAckMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaRight2FireAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}

class RoombaLeft1FireAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaLeft1Fire;

  RoombaLeft1FireAckMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaLeft1FireAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}

class RoombaLeft2FireAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaLeft2Fire;

  RoombaLeft2FireAckMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaLeft2FireAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}

class RoombaSafeAllMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.roombaSafeAll;

  RoombaSafeAllMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart);

  RoombaSafeAllMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);
}

class RoombaSafeAllAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.roombaSafeAll;

  RoombaSafeAllAckMessage.encode() : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  RoombaSafeAllAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }
}
