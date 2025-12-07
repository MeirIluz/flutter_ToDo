import 'dart:typed_data';

import 'package:octavius_message_api/octavius_message_api.dart';
import 'package:octavius_message_api/src/domain/models/base_messages/atmel_pwm_message_base.dart';
import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

//! AtmelArmPwmCommand Message
class AtmelArmPwmCommandMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelArmPwmCommand;

  AtmelArmPwmCommandMessage.encode(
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

  AtmelArmPwmCommandMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);

  @override
  String toString() {
    return "${BackEndConstants.atmelArmPwmCommandMessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelFirePwmCommand Message
class AtmelFirePwmCommandMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelFirePwmCommand;

  AtmelFirePwmCommandMessage.encode(
      {required int pwmChannel1,
      required int pwmChannel2,
      required int mode1,
      required int mode2,
      required int pwmOn1,
      required int pwmOn2,
      required int imuStart,
      required int fireId})
      : super.encode(
            address: _address,
            opcode: _opcode,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart,
            id: fireId);

  AtmelFirePwmCommandMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);

  @override
  String toString() {
    return "${BackEndConstants.atmelFirePwmCommandMessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelLoadPwmCommand Message
class AtmelLoadPwmCommandMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelLoadPwmCommand;

  AtmelLoadPwmCommandMessage.encode(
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

  AtmelLoadPwmCommandMessage.decode({required Uint8List messageData})
      : super.decode(
            address: _address, opcode: _opcode, messageData: messageData);

  @override
  String toString() {
    return "${BackEndConstants.atmelLoadPwmCommandMessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelSafeSW2 Message
class AtmelSafeSW2Message extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelSafeSW2;
  late int _pinNumber;
  late int _valueForPort;
  late int _lidarEnable;

  AtmelSafeSW2Message.encode(
      {required int pinNumber,
      required int valueForPort,
      required int lidarEnable})
      : _pinNumber = pinNumber,
        _valueForPort = valueForPort,
        _lidarEnable = lidarEnable,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelSafeSW2Placements.pinNumber, _pinNumber);
    setMessageByteValue(AtmelSafeSW2Placements.valueForPort, _valueForPort);
    setMessageByteValue(AtmelSafeSW2Placements.lidarEnable, _lidarEnable);
    initSignature();
  }

  AtmelSafeSW2Message.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _pinNumber =
        getMessageByteValue(messageData, AtmelSafeSW2Placements.pinNumber);
    _valueForPort =
        getMessageByteValue(messageData, AtmelSafeSW2Placements.valueForPort);
    _lidarEnable =
        getMessageByteValue(messageData, AtmelSafeSW2Placements.lidarEnable);
    buffer.asInt8List().setAll(0, messageData);
    initSignature();
  }

  int get pinNumber => _pinNumber;

  int get valueForPort => _valueForPort;

  int get lidarEnable => _lidarEnable;

  set pinNumber(int newPinNumber) {
    _pinNumber = newPinNumber;
    setMessageByteValue(AtmelSafeSW2Placements.pinNumber, newPinNumber);
  }

  set valueForPort(int newValueForPort) {
    _valueForPort = newValueForPort;
    setMessageByteValue(AtmelSafeSW2Placements.valueForPort, newValueForPort);
  }

  set lidarEnable(int newLidarEnable) {
    _lidarEnable = newLidarEnable;
    setMessageByteValue(AtmelSafeSW2Placements.lidarEnable, newLidarEnable);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafeSW2MessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelSafetyStatusRequest Message
class AtmelSafetyStatusRequestMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelSafetyStatusRequest;

  AtmelSafetyStatusRequestMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  AtmelSafetyStatusRequestMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafetyStatusRequestMessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelServosDefaultValuesAssignment Message
class AtmelServosDefaultValuesAssignmentMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelServosDefaultValuesAssignment;
  late int _pwmChannel;
  late int _pwmSafe;
  late int _timeOperationSafeHigh;
  late int _pwmHighTolerance;
  late int _timeOperationSafeLow;
  late int _pwmLowTolerance;

  AtmelServosDefaultValuesAssignmentMessage.encode(
      {required int pwmSafe,
      required int timeOperationSafeHigh,
      required int pwmHighTolerance,
      required int timeOperationSafeLow,
      required int pwmLowTolerance,
      required int pwmChannel})
      : _pwmChannel = pwmChannel,
        _pwmSafe = pwmSafe,
        _timeOperationSafeHigh = timeOperationSafeHigh,
        _pwmHighTolerance = pwmHighTolerance,
        _timeOperationSafeLow = timeOperationSafeLow,
        _pwmLowTolerance = pwmLowTolerance,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmChannel, _pwmChannel);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmSafe, _pwmSafe);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeHigh,
        _timeOperationSafeHigh);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmHighTolerance,
        _pwmHighTolerance);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeLow,
        _timeOperationSafeLow);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmLowTolerance,
        _pwmLowTolerance);
    initSignature();
  }

  AtmelServosDefaultValuesAssignmentMessage.decode(
      {required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _pwmChannel = getMessageByteValue(
        messageData, AtmelServosDefaultValuesAssignmentPlacements.pwmChannel);
    _pwmSafe = getMessageByteValue(
        messageData, AtmelServosDefaultValuesAssignmentPlacements.pwmSafe);
    _timeOperationSafeHigh = getMessageByteValue(messageData,
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeHigh);
    _pwmHighTolerance = getMessageByteValue(messageData,
        AtmelServosDefaultValuesAssignmentPlacements.pwmHighTolerance);
    _timeOperationSafeLow = getMessageByteValue(messageData,
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeLow);
    _pwmLowTolerance = getMessageByteValue(messageData,
        AtmelServosDefaultValuesAssignmentPlacements.pwmLowTolerance);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get pwmChannel => _pwmChannel;

  int get pwmSafe => _pwmSafe;

  int get timeOperationSafeHigh => _timeOperationSafeHigh;

  int get pwmHighTolerance => _pwmHighTolerance;

  int get timeOperationSafeLow => _timeOperationSafeLow;

  int get pwmLowTolerance => _pwmLowTolerance;

  set pwmChannel(int newPwmChannel) {
    _pwmChannel = newPwmChannel;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmChannel, newPwmChannel);
  }

  set pwmSafe(int newPwmSafe) {
    _pwmSafe = newPwmSafe;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmSafe, newPwmSafe);
  }

  set timeOperationSafeHigh(int newTimeOperationSafeHigh) {
    _timeOperationSafeHigh = newTimeOperationSafeHigh;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeHigh,
        newTimeOperationSafeHigh);
  }

  set pwmHighTolerance(int newPwmHighTolerance) {
    _pwmHighTolerance = newPwmHighTolerance;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmHighTolerance,
        newPwmHighTolerance);
  }

  set timeOperationSafeLow(int newTimeOperationSafeLow) {
    _timeOperationSafeLow = newTimeOperationSafeLow;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.timeOperationSafeLow,
        newTimeOperationSafeLow);
  }

  set pwmLowTolerance(int newPwmLowTolerance) {
    _pwmLowTolerance = newPwmLowTolerance;
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentPlacements.pwmLowTolerance,
        newPwmLowTolerance);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelServosDefaultValuesAssignmentMessageDescription}: ${buffer.asUint8List()}";
  }
}

//! AtmelWeaponSetupCommand Message
class AtmelWeaponSetupCommandMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelWeaponSetupCommand;
  late int _loadState;
  late int _bulletCount;

  AtmelWeaponSetupCommandMessage.encode(
      {required int loadState, required int bulletCount})
      : _loadState = loadState,
        _bulletCount = bulletCount,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        AtmelWeaponSetupCommandPlacements.loadState, _loadState);
    setMessageByteValue(
        AtmelWeaponSetupCommandPlacements.bulletCount, _bulletCount);
    initSignature();
  }

  AtmelWeaponSetupCommandMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _loadState = getMessageByteValue(
        messageData, AtmelWeaponSetupCommandPlacements.loadState);
    _bulletCount = getMessageByteValue(
        messageData, AtmelWeaponSetupCommandPlacements.bulletCount);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get loadState => _loadState;

  int get bulletCount => _bulletCount;

  set loadState(int newLoadState) {
    _loadState = newLoadState;
    setMessageByteValue(
        AtmelWeaponSetupCommandPlacements.loadState, newLoadState);
  }

  set bulletCount(int newBulletCount) {
    _bulletCount = newBulletCount;
    setMessageByteValue(
        AtmelWeaponSetupCommandPlacements.bulletCount, newBulletCount);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelWeaponSetupCommandMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafetyTogglePwmCommandMessage extends AtmelPwmMessageBase {
  static const int _address = Addresses.pcToAtmel;
  late int _opcode;

  AtmelSafetyTogglePwmCommandMessage.encode(
      {required WeaponMode weaponMode,
      int pwmChannel1 = BackEndConstants.uint8Zero,
      int pwmChannel2 = BackEndConstants.uint8Zero,
      int mode1 = BackEndConstants.uint8Zero,
      int mode2 = BackEndConstants.uint8Zero,
      int pwmOn1 = BackEndConstants.uint8Zero,
      int pwmOn2 = BackEndConstants.uint8Zero,
      int imuStart = BackEndConstants.uint8Zero})
      : super.encode(
            address: _address,
            opcode: BackEndConstants.uint8Zero,
            pwmChannel1: pwmChannel1,
            pwmChannel2: pwmChannel2,
            mode1: mode1,
            mode2: mode2,
            pwmOn1: pwmOn1,
            pwmOn2: pwmOn2,
            imuStart: imuStart) {
    _opcode = weaponMode == WeaponMode.arm
        ? OpCodes.atmelSafetyTogglePwmCommandArm
        : OpCodes.atmelSafetyTogglePwmCommandSafe;
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  @override
  int get opcode => _opcode;

  @override
  String toString() {
    return "${BackEndConstants.atmelSafetyTogglePwmCommandMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelKarnafDischargeMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelKarnafDischarge;
  late int _pwmChannel;

  AtmelKarnafDischargeMessage.encode({required int pwmChannel})
      : _pwmChannel = pwmChannel,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        AtmelKarnafDischargePwmCommandPlacements.pwmChannel1, _pwmChannel);
    initSignature();
  }

  AtmelKarnafDischargeMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _pwmChannel = getMessageByteValue(
        messageData, AtmelKarnafDischargePwmCommandPlacements.pwmChannel1);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get pwmChannel => _pwmChannel;

  set pwmChannel(int newPwmChannel) {
    _pwmChannel = newPwmChannel;
    setMessageByteValue(
        AtmelKarnafDischargePwmCommandPlacements.pwmChannel1, newPwmChannel);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelKarnafDischargeMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelKarnafLoadMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelKarnafLoad;
  late int _pwmChannel;
  late int _pwmLiftAction;
  late int _pwmLoaderAction;
  late int _pwmLoadActionMid;

  AtmelKarnafLoadMessage.encode(
      {required int pwmLiftAction,
      required int pwmLoaderAction,
      required int pwmLoadActionMid,
      required int pwmChannel})
      : _pwmChannel = pwmChannel,
        _pwmLiftAction = pwmLiftAction,
        _pwmLoaderAction = pwmLoaderAction,
        _pwmLoadActionMid = pwmLoadActionMid,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelKarnafLoadPlacements.pwmChannel, _pwmChannel);
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLiftAction, _pwmLiftAction);
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLoaderAction, _pwmLoaderAction);
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLoadActionMid, _pwmLoadActionMid);
    initSignature();
  }

  AtmelKarnafLoadMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _pwmChannel =
        getMessageByteValue(messageData, AtmelKarnafLoadPlacements.pwmChannel);
    _pwmLiftAction = getMessageByteValue(
        messageData, AtmelKarnafLoadPlacements.pwmLiftAction);
    _pwmLoaderAction = getMessageByteValue(
        messageData, AtmelKarnafLoadPlacements.pwmLoaderAction);
    _pwmLoadActionMid = getMessageByteValue(
        messageData, AtmelKarnafLoadPlacements.pwmLoadActionMid);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get pwmChannel => _pwmChannel;

  int get pwmLiftAction => _pwmLiftAction;

  int get pwmLoaderAction => _pwmLoaderAction;

  int get pwmLoadAction => _pwmLoadActionMid;

  set pwmChannel(int newPwmChannel) {
    _pwmChannel = newPwmChannel;
    setMessageByteValue(AtmelKarnafLoadPlacements.pwmChannel, newPwmChannel);
  }

  set pwmLiftAction(int newTimeOperationSafeHigh) {
    _pwmLiftAction = newTimeOperationSafeHigh;
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLiftAction, newTimeOperationSafeHigh);
  }

  set pwmLoaderAction(int newPwmHighTolerance) {
    _pwmLoaderAction = newPwmHighTolerance;
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLoaderAction, newPwmHighTolerance);
  }

  set pwmLoadAction(int newTimeOperationSafeLow) {
    _pwmLoadActionMid = newTimeOperationSafeLow;
    setMessageByteValue(
        AtmelKarnafLoadPlacements.pwmLoadActionMid, newTimeOperationSafeLow);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelKarnafLoadMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelCheckRangeMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.checkRange;
  late int _status;
  late int? _manualRange;

  AtmelCheckRangeMessage.encode({required int status, int? manualRange})
      : _status = status,
        _manualRange = manualRange,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(CheckRangePlacements.status, _status);
    setMessageByteValue(CheckRangePlacements.manualRange, _manualRange ?? 0);
    initSignature();
  }

  AtmelCheckRangeMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status = getMessageByteValue(messageData, CheckRangePlacements.status);
    _manualRange =
        getMessageByteValue(messageData, CheckRangePlacements.manualRange);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  int? get range => _manualRange;

  set status(int newfield1) {
    _status = newfield1;
    setMessageByteValue(CheckRangePlacements.status, newfield1);
  }

  set range(int? newfield1) {
    _manualRange = newfield1;
    setMessageByteValue(CheckRangePlacements.manualRange, newfield1 ?? 0);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmCheckRangeMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelStartStabMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelStartStab;
  late int _status;

  AtmelStartStabMessage.encode({
    required int status,
  })  : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelStartStabPlacements.status, _status);
    initSignature();
  }

  AtmelStartStabMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status = getMessageByteValue(messageData, AtmelStartStabPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newfield1) {
    _status = newfield1;
    setMessageByteValue(AtmelStartStabPlacements.status, newfield1);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelStartStabMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelStartAimCalibMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.atmelStartAimCalib;

  AtmelStartAimCalibMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  AtmelStartAimCalibMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelStartAimCalibMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafeSwitch2OnMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.safeSwitch2On;

  late int _switchAddress;
  late int _status;

  AtmelSafeSwitch2OnMessage.encode(
      {required int switchAddress, required int status})
      : _switchAddress = switchAddress,
        _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);

    setMessageByteValue(
        AtmelSafeSwitch2OnPlacements.switchAddress, _switchAddress);
    setMessageByteValue(AtmelSafeSwitch2OnPlacements.status, _status);
    initSignature();
  }

  AtmelSafeSwitch2OnMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _switchAddress = getMessageByteValue(
        messageData, AtmelSafeSwitch2OnPlacements.switchAddress);
    _status =
        getMessageByteValue(messageData, AtmelSafeSwitch2OnPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get switchAddress => _switchAddress;

  int get status => _status;

  set switchAddress(int newAddress) {
    _switchAddress = newAddress;
    setMessageByteValue(AtmelSafeSwitch2OnPlacements.switchAddress, newAddress);
  }

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(AtmelSafeSwitch2OnPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafeSwitch2OnMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafeSwitch1OnMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.safeSwitch1On;
  late int _status;

  AtmelSafeSwitch1OnMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelSafeSwitch1OnPlacements.status, _status);
    initSignature();
  }

  AtmelSafeSwitch1OnMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, AtmelSafeSwitch1OnPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(AtmelSafeSwitch1OnPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafeSwitch1OnMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafeSwitchOffMessage extends MessageBase {
  static const int _address = Addresses.pcToAtmel;
  static const int _opcode = OpCodes.safeSwitchesOff;
  late int _status;

  AtmelSafeSwitchOffMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelSafeSwitchesOffPlacements.status, _status);
    initSignature();
  }

  AtmelSafeSwitchOffMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, AtmelSafeSwitchesOffPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(AtmelSafeSwitchesOffPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafeSwitchesOffMessageDescription}: ${buffer.asUint8List()}";
  }
}
