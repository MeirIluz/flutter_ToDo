import 'dart:typed_data';

import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';
import 'package:octavius_message_api/src/globals/constants/message_values.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

class AtmelLoadOperationAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelLoadOperationAck;
  late int _status;

  AtmelLoadOperationAckMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelLoadOperationAckPlacements.status, _status);
    initSignature();
  }

  AtmelLoadOperationAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status = getMessageByteValue(
        messageData, AtmelLoadOperationAckPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(AtmelLoadOperationAckPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelLoadOperationAckMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafeSW2AckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelSafeSW2Ack;
  late int _status;

  AtmelSafeSW2AckMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelSafeSW2AckPlacements.status, _status);
    initSignature();
  }

  AtmelSafeSW2AckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status =
        getMessageByteValue(messageData, AtmelSafeSW2AckPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int newStatus) {
    _status = newStatus;
    setMessageByteValue(AtmelSafeSW2AckPlacements.status, newStatus);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafeSW2AckMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafetyStatusReplyMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelSafetyStatusReply;
  late int _safeVoltage;
  late int _middleVoltage;

  AtmelSafetyStatusReplyMessage.encode(
      {required int safeVoltage, required int middleVoltage})
      : _safeVoltage = safeVoltage,
        _middleVoltage = middleVoltage,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        AtmelSafetyStatusReplyPlacements.safeVoltage, _safeVoltage);
    setMessageByteValue(
        AtmelSafetyStatusReplyPlacements.middleVoltage, _middleVoltage);
    initSignature();
  }

  AtmelSafetyStatusReplyMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _safeVoltage = getMessageByteValue(
        messageData, AtmelSafetyStatusReplyPlacements.safeVoltage);
    _middleVoltage = getMessageByteValue(
        messageData, AtmelSafetyStatusReplyPlacements.middleVoltage);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get safeVoltage => _safeVoltage;

  int get middleVoltage => _middleVoltage;

  set safeVoltage(int newVoltage) {
    _safeVoltage = newVoltage;
    setMessageByteValue(
        AtmelSafetyStatusReplyPlacements.safeVoltage, newVoltage);
  }

  set middleVoltage(int newVoltage) {
    _middleVoltage = newVoltage;
    setMessageByteValue(
        AtmelSafetyStatusReplyPlacements.middleVoltage, newVoltage);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelSafetyStatusReplyMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelServosDefaultValuesAssignmentAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelServosDefaultValuesAssignmentAck;
  late int _pwmChannel;
  late int _pwmSafe;
  late int _timeOperationSafeHigh;
  late int _pwmHighTolerance;
  late int _timeOperationSafeLow;
  late int _pwmLowTolerance;

  AtmelServosDefaultValuesAssignmentAckMessage.encode(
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
        AtmelServosDefaultValuesAssignmentAckPlacements.pwmChannel,
        _pwmChannel);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentAckPlacements.pwmSafe, _pwmSafe);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentAckPlacements.timeOperationSafeHigh,
        _timeOperationSafeHigh);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentAckPlacements.pwmHighTolerance,
        _pwmHighTolerance);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentAckPlacements.timeOperationSafeLow,
        _timeOperationSafeLow);
    setMessageByteValue(
        AtmelServosDefaultValuesAssignmentAckPlacements.pwmLowTolerance,
        _pwmLowTolerance);
    initSignature();
  }

  AtmelServosDefaultValuesAssignmentAckMessage.decode(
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
    return "${BackEndConstants.atmelServosDefaultValuesAssignmentAckMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelLoadAckMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelLoadAck;
  late int _status;

  AtmelLoadAckMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelLoadAckPlacements.status, _status);
    initSignature();
  }

  AtmelLoadAckMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _status = getMessageByteValue(messageData, AtmelLoadAckPlacements.status);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get status => _status;

  set status(int status) {
    _status = status;
    setMessageByteValue(AtmelLoadAckPlacements.status, status);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelLoadAckMessageDescription}: ${buffer.asUint8List()}";
  }
}

class DebugMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.opcodeDebugAngles;
  late int _loggerID;
  late int _deviceID;

  //! Atmel Message Fields
  late int _karnafPitch;
  late int _fireEnableStatus;
  late int _karnafPitchVel;
  late int _fireCommandRecieve;
  late int _fireCommandDone;

  //! Stm Message Fields
  late int _pitchCamera;
  late int _pitchDrone;
  late int _yawCamera;
  late int _yawDrone;

  DebugMessage.encodeAtmelMessage(
      {required int loggerID,
      required int deviceID,
      required int karnafPitch,
      required int fireEnableStatus,
      required int karnafPitchVel,
      required int fireCommandRecieve,
      required int fireCommandDone,
      required int wantedAnglePitch})
      : _loggerID = loggerID,
        _deviceID = deviceID,
        _karnafPitch = karnafPitch,
        _fireEnableStatus = fireEnableStatus,
        _karnafPitchVel = karnafPitchVel,
        _fireCommandRecieve = fireCommandRecieve,
        _fireCommandDone = fireCommandDone,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelDebugAnglesPlacements.loggerID, _loggerID);
    setMessageByteValue(AtmelDebugAnglesPlacements.deviceID, _deviceID);
    setMessageByteValue(AtmelDebugAnglesPlacements.karnafPitch, _karnafPitch);
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireEnableStatus, _fireEnableStatus);
    setMessageByteValue(
        AtmelDebugAnglesPlacements.karnafPitchVel, _karnafPitchVel);
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireCommandReceive, _fireCommandRecieve);
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireCommandDone, _fireCommandDone);

    initSignature();
  }

  DebugMessage.encodeStmMessage({
    required int loggerID,
    required int deviceID,
    required int pitchCamera,
    required int pitchDrone,
    required int yawCamera,
    required int yawDrone,
  })  : _loggerID = loggerID,
        _deviceID = deviceID,
        _pitchCamera = pitchCamera,
        _pitchDrone = pitchDrone,
        _yawCamera = yawCamera,
        _yawDrone = yawDrone,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelDebugAnglesPlacements.loggerID, _loggerID);
    setMessageByteValue(AtmelDebugAnglesPlacements.deviceID, _deviceID);
    setMessageByteValue(StmDebugAnglesPlacements.pitchCamera, _pitchCamera);
    setMessageByteValue(StmDebugAnglesPlacements.pitchDrone, _pitchDrone);
    setMessageByteValue(StmDebugAnglesPlacements.yawCamera, _yawCamera);
    setMessageByteValue(StmDebugAnglesPlacements.yawDrone, _yawDrone);

    initSignature();
  }

  DebugMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _loggerID =
        getMessageByteValue(messageData, AtmelDebugAnglesPlacements.loggerID);
    _deviceID =
        getMessageByteValue(messageData, AtmelDebugAnglesPlacements.deviceID);
    if (deviceID == MessageBoolean.defOn) {
      _karnafPitch = getMessageByteValue(
          messageData, AtmelDebugAnglesPlacements.karnafPitch);
      _fireEnableStatus = getMessageByteValue(
          messageData, AtmelDebugAnglesPlacements.fireEnableStatus);
      _karnafPitchVel = getMessageByteValue(
          messageData, AtmelDebugAnglesPlacements.karnafPitchVel);
      _fireCommandRecieve = getMessageByteValue(
          messageData, AtmelDebugAnglesPlacements.fireCommandReceive);
      _fireCommandDone = getMessageByteValue(
          messageData, AtmelDebugAnglesPlacements.fireCommandDone);
    }
    if (deviceID == MessageBoolean.defOff) {
      _pitchCamera = getMessageByteValue(
          messageData, StmDebugAnglesPlacements.pitchCamera);
      _pitchDrone =
          getMessageByteValue(messageData, StmDebugAnglesPlacements.pitchDrone);
      _yawCamera =
          getMessageByteValue(messageData, StmDebugAnglesPlacements.yawCamera);
      _yawDrone =
          getMessageByteValue(messageData, StmDebugAnglesPlacements.yawDrone);
    }
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get loggerID => _loggerID;

  int get deviceID => _deviceID;

  int get karnafPitch => _karnafPitch;

  int get fireEnableStatus => _fireEnableStatus;

  int get karnafPitchVel => _karnafPitchVel;

  int get fireCommandRecieve => _fireCommandRecieve;

  int get fireCommandDone => _fireCommandDone;

  int get pitchCamera => _pitchCamera;

  int get pitchDrone => _pitchDrone;

  int get yawCamera => _yawCamera;

  int get yawDrone => _yawDrone;

  set newLoggerId(int newLoggerID) {
    _loggerID = newLoggerID;
    setMessageByteValue(AtmelDebugAnglesPlacements.loggerID, _loggerID);
  }

  set newDeviceId(int newDeviceID) {
    _deviceID = newDeviceID;
    setMessageByteValue(AtmelDebugAnglesPlacements.deviceID, _deviceID);
  }

  set newKarnafPitch(int newKarnafPitch) {
    _karnafPitch = newKarnafPitch;
    setMessageByteValue(AtmelDebugAnglesPlacements.karnafPitch, _karnafPitch);
  }

  set newFireEnableStatus(int newFireEnableStatus) {
    _fireEnableStatus = newFireEnableStatus;
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireEnableStatus, _fireEnableStatus);
  }

  set newKarnafPitchVel(int newKarnafPitchVel) {
    _karnafPitchVel = newKarnafPitchVel;
    setMessageByteValue(
        AtmelDebugAnglesPlacements.karnafPitchVel, _karnafPitchVel);
  }

  set newFireCommandRecieve(int newFireCommandReceive) {
    _fireCommandRecieve = newFireCommandReceive;
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireCommandReceive, _fireCommandRecieve);
  }

  set newFireCommandDrone(int newFireCommandDone) {
    _fireCommandDone = newFireCommandDone;
    setMessageByteValue(
        AtmelDebugAnglesPlacements.fireCommandDone, _fireCommandDone);
  }

  set newPitchCamera(int newpitchCamera) {
    _pitchCamera = newpitchCamera;
    setMessageByteValue(StmDebugAnglesPlacements.pitchCamera, _pitchCamera);
  }

  set newPitchDrone(int newPitchDrone) {
    _pitchDrone = newPitchDrone;
    setMessageByteValue(StmDebugAnglesPlacements.pitchDrone, _pitchDrone);
  }

  set newYawCamera(int newYawCamera) {
    _yawCamera = newYawCamera;
    setMessageByteValue(StmDebugAnglesPlacements.yawCamera, _yawCamera);
  }

  set newYawDrone(int newYawDrone) {
    _yawDrone = newYawDrone;
    setMessageByteValue(StmDebugAnglesPlacements.yawDrone, _yawDrone);
  }

  @override
  String toString() {
    return "${BackEndConstants.debugAngleMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelSafeSwitch2ReportMessage extends MessageBase {
  static const int _address = Addresses.stmToPc;
  static const int _opcode = OpCodes.safeSwitch2Report;
  late int _status;

  AtmelSafeSwitch2ReportMessage.encode({required int status})
      : _status = status,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(SafeSwitchReportsPlacements.status, _status);
    initSignature();
  }

  AtmelSafeSwitch2ReportMessage.decode({required Uint8List messageData})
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
    return "${BackEndConstants.atmelSafeSwitch2ReportMessageDescription}: ${buffer.asUint8List()}";
  }
}

class AtmelErrorMessage extends MessageBase {
  static const int _address = Addresses.atmelToPc;
  static const int _opcode = OpCodes.atmelErrorMessage;
  late int _errorNum;

  AtmelErrorMessage.encode({required int errorNum})
      : _errorNum = errorNum,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(AtmelErrorMessagePlacements.errorNum, _errorNum);
    initSignature();
  }

  AtmelErrorMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _errorNum =
        getMessageByteValue(messageData, AtmelErrorMessagePlacements.errorNum);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get errorNum => _errorNum;

  set errorNum(int newErrorNum) {
    _errorNum = newErrorNum;
    setMessageByteValue(AtmelErrorMessagePlacements.errorNum, newErrorNum);
  }

  @override
  String toString() {
    return "${BackEndConstants.atmelErrorMessageDescription}: ${buffer.asUint8List()}";
  }
}
