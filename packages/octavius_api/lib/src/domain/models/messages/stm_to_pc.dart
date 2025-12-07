import 'dart:typed_data';

import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

class StmSafeSWAckMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.stmSafeSWAck;
  late int _status;

  StmSafeSWAckMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSafeSWAckPlacements.status, _status);
    initSignature();
  }

  StmSafeSWAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status = getMessageByteValue(messageData, StmSafeSWAckPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmSafeSWAckPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSWAckMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafetyStatusReplyMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.stmSafetyStatusReply;
  late int _safeVoltage;
  late int _middleVoltage;

  StmSafetyStatusReplyMessage.encode(
      {required int safeVoltage, required int middleVoltage})
      : _safeVoltage = safeVoltage,
        _middleVoltage = middleVoltage,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        StmSafetyStatusReplyPlacements.safeVoltage, _safeVoltage);
    setMessageByteValue(
        StmSafetyStatusReplyPlacements.middleVoltage, _middleVoltage);
    initSignature();
  }

  StmSafetyStatusReplyMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _safeVoltage = getMessageByteValue(
        messageData, StmSafetyStatusReplyPlacements.safeVoltage);
    _middleVoltage = getMessageByteValue(
        messageData, StmSafetyStatusReplyPlacements.middleVoltage);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get safeVoltage => _safeVoltage;

  int get middleVoltage => _middleVoltage;

  set safeVoltage(int voltage) {
    _safeVoltage = voltage;
    setMessageByteValue(StmSafetyStatusReplyPlacements.safeVoltage, voltage);
  }

  set middleVoltage(int voltage) {
    _middleVoltage = voltage;
    setMessageByteValue(StmSafetyStatusReplyPlacements.middleVoltage, voltage);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafetyStatusReplyMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSystemStatusReplyMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.stmSystemStatusReply;
  late int _angleYaw;
  late int _anglePitch;
  late int _weaponMode;
  late int _gimbleMode;
  late int _mainVoltage;
  late int _bulletCount;
  late int _range;
  late int _allowFire;
  late int _currentLimit;

  StmSystemStatusReplyMessage.encode(
      {required int angleYaw,
      required int anglePitch,
      required int weaponMode,
      required int gimbleMode,
      required int mainVoltage,
      required int bulletCount,
      required int range,
      required int allowFire,
      required int currentLimit})
      : _range = range,
        _allowFire = allowFire,
        _bulletCount = bulletCount,
        _mainVoltage = mainVoltage,
        _weaponMode = weaponMode,
        _gimbleMode = gimbleMode,
        _anglePitch = anglePitch,
        _angleYaw = angleYaw,
        _currentLimit = currentLimit,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSystemStatusReplyPlacements.angleYaw, _angleYaw);
    setMessageByteValue(StmSystemStatusReplyPlacements.anglePitch, _anglePitch);
    setMessageByteValue(
        StmSystemStatusReplyPlacements.mainVoltage, _mainVoltage);
    setMessageByteValue(
        StmSystemStatusReplyPlacements.bulletCount, _bulletCount);
    setMessageByteValue(StmSystemStatusReplyPlacements.range, _range);
    setMessageByteValue(StmSystemStatusReplyPlacements.allowFire, _allowFire);
    setMessageByteValue(
        StmSystemStatusReplyPlacements.currentLimit, _currentLimit);
    _writeWeaponGimbleMode();
    initSignature();
  }

  StmSystemStatusReplyMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _angleYaw = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.angleYaw);
    _anglePitch = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.anglePitch);
    _mainVoltage = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.mainVoltage);
    _bulletCount = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.bulletCount);
    _range =
        getMessageByteValue(messageData, StmSystemStatusReplyPlacements.range);
    _allowFire = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.allowFire);
    _currentLimit = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.currentLimit);
    int weaponGimbleMode = getMessageByteValue(
        messageData, StmSystemStatusReplyPlacements.weaponGimbleMode);
    _weaponMode = MessageUtils.getUint8Msb(weaponGimbleMode);
    _gimbleMode = MessageUtils.getUint8Lsb(weaponGimbleMode);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get angleYaw => _angleYaw;

  int get anglePitch => _anglePitch;

  int get weaponMode => _weaponMode;

  int get gimbleMode => _gimbleMode;

  int get mainVoltage => _mainVoltage;

  int get bulletCount => _bulletCount;

  int get range => _range;

  int get allowFire => _allowFire;

  int get currentLimit => _currentLimit;

  set angleYaw(int newAngleYaw) {
    _angleYaw = newAngleYaw;
    setMessageByteValue(StmSystemStatusReplyPlacements.angleYaw, newAngleYaw);
  }

  set anglePitch(int newAnglePitch) {
    _anglePitch = newAnglePitch;
    setMessageByteValue(
        StmSystemStatusReplyPlacements.anglePitch, newAnglePitch);
  }

  set weaponMode(int newWeaponMode) {
    _weaponMode = newWeaponMode;
    _writeWeaponGimbleMode();
  }

  set gimbleMode(int newGimbleMode) {
    _gimbleMode = newGimbleMode;
    _writeWeaponGimbleMode();
  }

  set mainVoltage(int newMainVoltage) {
    _mainVoltage = newMainVoltage;
    setMessageByteValue(
        StmSystemStatusReplyPlacements.mainVoltage, newMainVoltage);
  }

  set bulletCount(int newBulletCount) {
    _bulletCount = newBulletCount;
    setMessageByteValue(
        StmSystemStatusReplyPlacements.bulletCount, newBulletCount);
  }

  set range(int newRange) {
    _range = newRange;
    setMessageByteValue(StmSystemStatusReplyPlacements.range, newRange);
  }

  set allowFire(int newLedStatus) {
    _allowFire = newLedStatus;
    setMessageByteValue(StmSystemStatusReplyPlacements.allowFire, newLedStatus);
  }

  set currentLimit(int newInfoMsg) {
    _currentLimit = newInfoMsg;
    setMessageByteValue(
        StmSystemStatusReplyPlacements.currentLimit, newInfoMsg);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSystemStatusReplyMessageDescription}: ${buffer.asUint8List()}";
  }

  void _writeWeaponGimbleMode() {
    MessageUtils.writeByteToIndex(
        buffer,
        StmSystemStatusReplyPlacements.weaponGimbleMode,
        MessageUtils.mergeUint8(_weaponMode, _gimbleMode));
  }
}

class StmErrorMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.stmErrorMessage;
  late int _errorNum;
  late int? _bootTimer;

  StmErrorMessage.encode({required int errorNum, int? bootTimer})
      : _errorNum = errorNum,
        _bootTimer = bootTimer ?? bootTimer,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmErrorMessagePlacements.errorNum, _errorNum);
    if (_bootTimer != null) {
      setMessageByteValue(StmErrorMessagePlacements.bootTimer, _bootTimer!);
    }
    initSignature();
  }

  StmErrorMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _errorNum =
        getMessageByteValue(messageData, StmErrorMessagePlacements.errorNum);
    _bootTimer =
        getMessageByteValue(messageData, StmErrorMessagePlacements.bootTimer);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get errorNum => _errorNum;

  int get bootTimer => _bootTimer ?? 0;

  set errorNum(int newErrorNum) {
    _errorNum = newErrorNum;
    setMessageByteValue(StmErrorMessagePlacements.errorNum, newErrorNum);
  }

  set bootTimer(int newBootTimer) {
    _bootTimer = newBootTimer;
    setMessageByteValue(StmErrorMessagePlacements.bootTimer, newBootTimer);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmErrorMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafeSwitch1ReportMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.safeSwitch1Report;
  late int _status;

  StmSafeSwitch1ReportMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(SafeSwitchReportsPlacements.status, _status);
    initSignature();
  }

  StmSafeSwitch1ReportMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, SafeSwitchReportsPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(SafeSwitchReportsPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSwitch1ReportMessageDescription}: ${buffer.asUint8List()}";
  }
}

class IRToggleAckMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.stmIRMessage;
  late int _status;

  IRToggleAckMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmIRTogglePlacements.valueSwitch, _status);
    initSignature();
  }

  IRToggleAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, StmIRTogglePlacements.valueSwitch);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmIRTogglePlacements.valueSwitch, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSwitch2OnMessageDescription}: ${buffer.asUint8List()}";
  }
}
