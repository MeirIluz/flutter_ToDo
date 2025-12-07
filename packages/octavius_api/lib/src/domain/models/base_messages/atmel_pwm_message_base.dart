import 'dart:typed_data';

import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

import 'message_base.dart';

class AtmelPwmMessageBase extends MessageBase {
  late int _pwmChannel1;
  late int _pwmChannel2;
  late int _mode1;
  late int _mode2;
  late int _pwmOn1;
  late int _pwmOn2;
  late int _imuStart;
  late int? _id;

  AtmelPwmMessageBase.encode(
      {required int address,
      required int opcode,
      required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart,
      int? id})
      : _pwmChannel1 = pwmChannel1,
        _pwmChannel2 = pwmChannel2,
        _mode1 = mode1,
        _mode2 = mode2,
        _pwmOn1 = pwmOn1,
        _pwmOn2 = pwmOn2,
        _imuStart = imuStart,
        _id = id,
        super(address: address, opcode: opcode) {
    MessageUtils.fillGenericByteData(address, opcode, buffer);
    setMessageByteValue(AtmelPwmServoPlacements.pwmChannel1, _pwmChannel1);
    setMessageByteValue(AtmelPwmServoPlacements.pwmChannel2, _pwmChannel2);
    setMessageByteValue(AtmelPwmServoPlacements.mode1, _mode1);
    setMessageByteValue(AtmelPwmServoPlacements.mode2, _mode2);
    setMessageByteValue(AtmelPwmServoPlacements.pwmOn1, _pwmOn1);
    setMessageByteValue(AtmelPwmServoPlacements.pwmOn2, _pwmOn2);
    setMessageByteValue(AtmelPwmServoPlacements.imuStart, _imuStart);
    if (id != null) {
      setMessageByteValue(AtmelPwmServoPlacements.id, _id!);
    }
    initSignature();
  }

  AtmelPwmMessageBase.decode(
      {required int address,
      required int opcode,
      required Uint8List messageData})
      : super(address: address, opcode: opcode) {
    _pwmChannel1 =
        getMessageByteValue(messageData, AtmelPwmServoPlacements.pwmChannel1);
    _pwmChannel2 =
        getMessageByteValue(messageData, AtmelPwmServoPlacements.pwmChannel2);
    _mode1 = getMessageByteValue(messageData, AtmelPwmServoPlacements.mode1);
    _mode2 = getMessageByteValue(messageData, AtmelPwmServoPlacements.mode2);
    _pwmOn1 = getMessageByteValue(messageData, AtmelPwmServoPlacements.pwmOn1);
    _pwmOn2 = getMessageByteValue(messageData, AtmelPwmServoPlacements.pwmOn2);
    _imuStart =
        getMessageByteValue(messageData, AtmelPwmServoPlacements.imuStart);
    _id = getMessageByteValue(messageData, AtmelPwmServoPlacements.id);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get pwmChannel1 => _pwmChannel1;

  int get pwmChannel2 => _pwmChannel2;

  int get mode1 => _mode1;

  int get mode2 => _mode2;

  int get pwmOn1 => _pwmOn1;

  int get pwmOn2 => _pwmOn2;

  int get imuStart => _imuStart;

  set pwmChannel1(int newPwmChannel1) {
    _pwmChannel1 = newPwmChannel1;
    setMessageByteValue(AtmelPwmServoPlacements.pwmChannel1, newPwmChannel1);
  }

  set pwmChannel2(int newPwmChannel2) {
    _pwmChannel2 = newPwmChannel2;
    setMessageByteValue(AtmelPwmServoPlacements.pwmChannel2, newPwmChannel2);
  }

  set mode1(int newMode1) {
    _mode1 = newMode1;
    setMessageByteValue(AtmelPwmServoPlacements.mode1, newMode1);
  }

  set mode2(int newMode2) {
    _mode2 = newMode2;
    setMessageByteValue(AtmelPwmServoPlacements.mode2, newMode2);
  }

  set pwmOn1(int newPwmOn1) {
    _pwmOn1 = newPwmOn1;
    setMessageByteValue(AtmelPwmServoPlacements.pwmOn1, newPwmOn1);
  }

  set pwmOn2(int newPwmOn2) {
    _pwmOn2 = newPwmOn2;
    setMessageByteValue(AtmelPwmServoPlacements.pwmOn2, newPwmOn2);
  }

  set imuStart(int newImuStart) {
    _imuStart = newImuStart;
    setMessageByteValue(AtmelPwmServoPlacements.imuStart, newImuStart);
  }
}
