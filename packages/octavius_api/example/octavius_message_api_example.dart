import 'dart:typed_data';

import 'package:octavius_message_api/octavius_message_api.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

void main() {}

// void encodedSafeSW() {
//   StmSafeSWMessage safeSWMessage =
//       StmSafeSWMessage.encode(pinNumber: 7, valueForPort: 100);
//   print(safeSWMessage.valueForPort);
//   print(safeSWMessage.buffer.asUint8List());
//   print(safeSWMessage.portAddress == StmSafeSWValues.portAddress);

//   print("encoded msg valid crc: ${safeSWMessage.isAuthentic()}");
// }

// void decodedUserControl() {
//   Uint8List messageData = Uint8List.fromList([
//     0x4B,
//     0x2A,
//     0x60,
//     12,
//     23,
//     45,
//     32,
//     0x55,
//     0x4C,
//     0x7D,
//     0xAA,
//     0x00,
//     0x00,
//     0x00,
//     0x00,
//     0x00
//   ]);

//   IMessage decodedMessage =
//       MessageBuilder().buildMessage(messageData: messageData);

//   print("decoded msg valid crc: ${decodedMessage.isAuthentic()}");

//   if (decodedMessage is StmSafeSWMessage) {
//     print("message type is: safe sw");
//   } else if (decodedMessage is StmSafetyStatusRequestMessage) {
//     print("message type is: safety status request");
//   } else if (decodedMessage is StmUserControlMessage) {
//     print("message type is: user control");
//     print("xSpeedDir: ${decodedMessage.xSpeedDir}");
//   }
// }

// void encodedUserControl() {
//   StmUserControlMessage userControlMessage = StmUserControlMessage.encode(
//       xSpeedDir: 1213,
//       ySpeedDir: 123,
//       position: Position.combat,
//       ledEnable: MessageBoolean.defOn);

//   print("user control valid crc: ${userControlMessage.isAuthentic()}");
//   print(
//       "is user control mode equal to STAB: ${userControlMessage.position == Position.parking}");
//   print(userControlMessage.buffer.asUint8List());
// }

// void encodedSystemStatusReply() {
//   StmSystemStatusReplyMessage userControlMessage =
//       StmSystemStatusReplyMessage.encode(
//           angleYaw: 12,
//           anglePitch: 12,
//           weaponMode: WeaponMode.arm,
//           gimbleMode: GimbalMode.calibration,
//           mainVoltage: 17,
//           bulletCount: 0,
//           range: 123,
//           ledStatus: MessageBoolean.defOn,
//           infoMsg: 0x00);

//   print(userControlMessage);
//   print(userControlMessage.buffer.asUint8List()[7] ==
//       MessageUtils.mergeUint8(WeaponMode.arm,
//           GimbalMode.calibration));
//   print(userControlMessage.buffer.asUint8List()[7]);
// }
