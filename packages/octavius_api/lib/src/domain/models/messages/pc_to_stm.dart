import 'dart:typed_data';

import 'package:octavius_message_api/octavius_message_api.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';
import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';

class StmSafeSWMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.stmSafeSW;
  late int _portAddress;
  late int _pinNumber;
  late int _valueForPort;

  StmSafeSWMessage.encode(
      {required int pinNumber, required int valueForPort, int? portAddress})
      : _portAddress = portAddress ?? StmSafeSWValues.portAddress.value,
        _pinNumber = pinNumber,
        _valueForPort = valueForPort,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSafeSWPlacements.portAddress, _portAddress);
    setMessageByteValue(StmSafeSWPlacements.pinNumber, _pinNumber);
    setMessageByteValue(StmSafeSWPlacements.valueForPort, _valueForPort);
    initSignature();
  }

  StmSafeSWMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _portAddress =
        getMessageByteValue(messageData, StmSafeSWPlacements.portAddress);
    _pinNumber =
        getMessageByteValue(messageData, StmSafeSWPlacements.pinNumber);
    _valueForPort =
        getMessageByteValue(messageData, StmSafeSWPlacements.valueForPort);
    buffer.asInt8List().setAll(0, messageData);
    initSignature();
  }

  int get portAddress => _portAddress;

  int get pinNumber => _pinNumber;

  int get valueForPort => _valueForPort;

  set portAddress(int newPortAddress) {
    _portAddress = newPortAddress;
    setMessageByteValue(StmSafeSWPlacements.portAddress, newPortAddress);
  }

  set pinNumber(int newPinNumber) {
    _pinNumber = newPinNumber;
    setMessageByteValue(StmSafeSWPlacements.pinNumber, newPinNumber);
  }

  set valueForPort(int newValueForPort) {
    _valueForPort = newValueForPort;
    setMessageByteValue(StmSafeSWPlacements.valueForPort, newValueForPort);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSWMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafetyStatusRequestMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.stmSafetyStatusRequest;

  StmSafetyStatusRequestMessage.encode()
      : super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    initSignature();
  }

  StmSafetyStatusRequestMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafetyStatusRequestMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmUserControlMessage extends MessageBase {
  late int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.stmUserControl;
  late int _xSpeedDir;
  late int _ySpeedDir;
  late int _position;
  late int _ledEnable;

  StmUserControlMessage.encode(
      {required super.address,
      required int xSpeedDir,
      required int ySpeedDir,
      required int position,
      required int ledEnable})
      : _ySpeedDir = ySpeedDir,
        _xSpeedDir = xSpeedDir,
        _ledEnable = ledEnable,
        _position = position,
        super(opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmUserControlPlacements.xSpeedDir, _xSpeedDir);
    setMessageByteValue(StmUserControlPlacements.ySpeedDir, _ySpeedDir);
    setMessageByteValue(StmUserControlPlacements.position, _position);
    setMessageByteValue(StmUserControlPlacements.ledEnable, _ledEnable);
    initSignature();
  }

  StmUserControlMessage.decode({required Uint8List messageData})
      : super(
            address: messageData[UniversalPlacements.opcode.index],
            opcode: _opcode) {
    _xSpeedDir =
        getMessageByteValue(messageData, StmUserControlPlacements.xSpeedDir);
    _ySpeedDir =
        getMessageByteValue(messageData, StmUserControlPlacements.ySpeedDir);
    _position =
        getMessageByteValue(messageData, StmUserControlPlacements.position);
    _ledEnable =
        getMessageByteValue(messageData, StmUserControlPlacements.ledEnable);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get xSpeedDir => _xSpeedDir;

  int get ySpeedDir => _ySpeedDir;

  int get ledEnable => _ledEnable;

  int get position => _position;

  set address(int address) {
    _address = address;
    setMessageByteValue(UniversalPlacements.address, address);
  }

  set xSpeedDir(int newXSpeedDir) {
    _xSpeedDir = newXSpeedDir;
    setMessageByteValue(StmUserControlPlacements.xSpeedDir, newXSpeedDir);
  }

  set ySpeedDir(int newYSpeedDir) {
    _ySpeedDir = newYSpeedDir;
    setMessageByteValue(StmUserControlPlacements.ySpeedDir, newYSpeedDir);
  }

  set ledEnable(int newLedEnable) {
    _ledEnable = newLedEnable;
    setMessageByteValue(StmUserControlPlacements.ledEnable, newLedEnable);
  }

  set position(int newPosition) {
    _position = newPosition;
    setMessageByteValue(StmUserControlPlacements.position, newPosition);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmUserControlMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafeSwitch1OnMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.safeSwitch1On;
  late int _switchAddress;
  late int _status;

  StmSafeSwitch1OnMessage.encode(
      {required int switchAddress, required int status})
      : _switchAddress = switchAddress,
        _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        StmSafeSwitch1OnPlacements.switchAddress, _switchAddress);
    setMessageByteValue(StmSafeSwitch1OnPlacements.status, _status);
    initSignature();
  }

  StmSafeSwitch1OnMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _switchAddress = getMessageByteValue(
        messageData, StmSafeSwitch1OnPlacements.switchAddress);
    _status =
        getMessageByteValue(messageData, StmSafeSwitch1OnPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get switchAddress => _switchAddress;

  int get status => _status;

  set switchAddress(int newAddress) {
    _switchAddress = newAddress;
    setMessageByteValue(StmSafeSwitch1OnPlacements.switchAddress, newAddress);
  }

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmSafeSwitch1OnPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSwitch1OnMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafeSwitch2OnMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.safeSwitch2On;
  late int _status;

  StmSafeSwitch2OnMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSafeSwitch2OnPlacements.status, _status);
    initSignature();
  }

  StmSafeSwitch2OnMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, StmSafeSwitch2OnPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmSafeSwitch2OnPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSwitch2OnMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafeSwitchOffMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.safeSwitchesOff;
  late int _status;

  StmSafeSwitchOffMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSafeSwitchesOffPlacements.status, _status);
    initSignature();
  }

  StmSafeSwitchOffMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, StmSafeSwitchesOffPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmSafeSwitchesOffPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.stmSafeSwitchesOffMessageDescription}: ${buffer.asUint8List()}";
  }
}

class StmSafetyTogglePwmCommandMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.atmelOpenSafety;
  late int _channel;
  late int _status;
  late int _channel2;
  late int _status2;

  StmSafetyTogglePwmCommandMessage.encode(
      {required int channel,
      required int status,
      required int channel2,
      required int status2})
      : _channel = channel,
        _status = status,
        _channel2 = channel2,
        _status2 = status2,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmSafetyTogglePwmCommandPlacements.channel, _channel);
    setMessageByteValue(StmSafetyTogglePwmCommandPlacements.status, _status);
    setMessageByteValue(
        StmSafetyTogglePwmCommandPlacements.channel2, _channel2);
    setMessageByteValue(StmSafetyTogglePwmCommandPlacements.status2, _status2);
    initSignature();
  }

  StmSafetyTogglePwmCommandMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _channel = getMessageByteValue(
        messageData, StmSafetyTogglePwmCommandPlacements.channel);
    _status = getMessageByteValue(
        messageData, StmSafetyTogglePwmCommandPlacements.status);
    _channel2 = getMessageByteValue(
        messageData, StmSafetyTogglePwmCommandPlacements.channel2);
    _status2 = getMessageByteValue(
        messageData, StmSafetyTogglePwmCommandPlacements.status2);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get channel => _channel;

  int get status => _status;

  int get channel2 => _channel2;

  int get status2 => _status2;

  set channel(int newChannel) {
    _channel = newChannel;
    setMessageByteValue(
        StmSafetyTogglePwmCommandPlacements.channel, newChannel);
  }

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(StmSafetyTogglePwmCommandPlacements.status, newStatus);
  }

  set channel2(int newChannel2) {
    _channel2 = newChannel2;
    setMessageByteValue(
        StmSafetyTogglePwmCommandPlacements.channel2, newChannel2);
  }

  set status2(int newStatus2) {
    _status2 = newStatus2;
    setMessageByteValue(
        StmSafetyTogglePwmCommandPlacements.status2, newStatus2);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelOpenSafetyMessageMessageDescription}: ${buffer.asUint8List()}";
  }
}

class IRToggleMessage extends MessageBase {
  static const int _address = Addresses.pcToStm;
  static const int _opcode = OpCodes.stmIRMessage;
  late int _status;

  IRToggleMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(StmIRTogglePlacements.valueSwitch, _status);
    initSignature();
  }

  IRToggleMessage.decode({required Uint8List messageData})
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
