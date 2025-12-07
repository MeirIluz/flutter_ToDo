import 'package:octavius_message_api/src/globals/constants/constants.dart';

abstract class IMessagePlacement {
  int get idx;
  int get size;
}

enum UniversalPlacements implements IMessagePlacement {
  startByte(0, BackEndConstants.messageValueSize),
  address(1, BackEndConstants.messageValueSize),
  opcode(2, BackEndConstants.messageValueSize),
  crcStart(14, BackEndConstants.messageValueSize),
  crcEnd(15, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const UniversalPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelPwmServoPlacements implements IMessagePlacement {
  pwmChannel1(3, BackEndConstants.messageValueSize),
  pwmChannel2(8, BackEndConstants.messageValueSize),
  mode1(4, BackEndConstants.messageValueSize),
  id(5, BackEndConstants.messageValueSize),
  mode2(9, BackEndConstants.messageValueSize),
  pwmOn1(6, BackEndConstants.messageValueSize * 2),
  pwmOn2(11, BackEndConstants.messageValueSize * 2),
  imuStart(13, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelPwmServoPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafeSWPlacements implements IMessagePlacement {
  portAddress(3, BackEndConstants.messageValueSize * 4),
  pinNumber(7, BackEndConstants.messageValueSize),
  valueForPort(8, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmSafeSWPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmIRTogglePlacements implements IMessagePlacement {
  valueSwitch(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmIRTogglePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmUserControlPlacements implements IMessagePlacement {
  xSpeedDir(3, BackEndConstants.messageValueSize * 2),
  ySpeedDir(5, BackEndConstants.messageValueSize * 2),
  position(9, BackEndConstants.messageValueSize),
  ledEnable(10, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmUserControlPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSystemStatusReplyPlacements implements IMessagePlacement {
  angleYaw(3, BackEndConstants.messageValueSize * 2),
  anglePitch(5, BackEndConstants.messageValueSize * 2),
  weaponGimbleMode(7, BackEndConstants.messageValueSize),
  mainVoltage(8, BackEndConstants.messageValueSize),
  bulletCount(9, BackEndConstants.messageValueSize),
  range(10, BackEndConstants.messageValueSize * 2),
  allowFire(12, BackEndConstants.messageValueSize),
  currentLimit(13, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmSystemStatusReplyPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafetyStatusReplyPlacements implements IMessagePlacement {
  safeVoltage(3, BackEndConstants.messageValueSize * 2),
  middleVoltage(5, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const StmSafetyStatusReplyPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafeSWAckPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmSafeSWAckPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelArmPwmCommandPlacements implements IMessagePlacement {
  pwmChannel(3, BackEndConstants.messageValueSize),
  mode(4, BackEndConstants.messageValueSize),
  pwmArm(6, BackEndConstants.messageValueSize * 2),
  imuStartOp(13, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelArmPwmCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelFirePwmCommandPlacements implements IMessagePlacement {
  pwmChannel(3, BackEndConstants.messageValueSize),
  mode(4, BackEndConstants.messageValueSize),
  pwmFire(6, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelFirePwmCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelLoadPwmCommandPlacements implements IMessagePlacement {
  pwmChannel1(3, BackEndConstants.messageValueSize),
  pwmChannel2(8, BackEndConstants.messageValueSize),
  mode(9, BackEndConstants.messageValueSize),
  pwmLoadClose(11, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelLoadPwmCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelKarnafDischargePwmCommandPlacements implements IMessagePlacement {
  pwmChannel1(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelKarnafDischargePwmCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelServosDefaultValuesAssignmentPlacements implements IMessagePlacement {
  pwmChannel(3, BackEndConstants.messageValueSize),
  pwmSafe(4, BackEndConstants.messageValueSize * 2),
  timeOperationSafeHigh(6, BackEndConstants.messageValueSize * 2),
  pwmHighTolerance(8, BackEndConstants.messageValueSize * 2),
  timeOperationSafeLow(10, BackEndConstants.messageValueSize * 2),
  pwmLowTolerance(12, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelServosDefaultValuesAssignmentPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelWeaponSetupCommandPlacements implements IMessagePlacement {
  loadState(3, BackEndConstants.messageValueSize),
  bulletCount(4, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelWeaponSetupCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafeSW2Placements implements IMessagePlacement {
  pinNumber(3, BackEndConstants.messageValueSize),
  valueForPort(4, BackEndConstants.messageValueSize),
  lidarEnable(5, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelSafeSW2Placements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafetyStatusReplyPlacements implements IMessagePlacement {
  safeVoltage(3, BackEndConstants.messageValueSize * 2),
  middleVoltage(5, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelSafetyStatusReplyPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafeSW2AckPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelSafeSW2AckPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelLoadOperationAckPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelLoadOperationAckPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelServosDefaultValuesAssignmentAckPlacements
    implements IMessagePlacement {
  pwmChannel(3, BackEndConstants.messageValueSize),
  pwmSafe(4, BackEndConstants.messageValueSize * 2),
  timeOperationSafeHigh(6, BackEndConstants.messageValueSize * 2),
  pwmHighTolerance(8, BackEndConstants.messageValueSize * 2),
  timeOperationSafeLow(10, BackEndConstants.messageValueSize * 2),
  pwmLowTolerance(12, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelServosDefaultValuesAssignmentAckPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum JetsonCoordinatePlacements implements IMessagePlacement {
  trackingStatus(3, BackEndConstants.messageValueSize),
  yPixels(4, BackEndConstants.messageValueSize * 2),
  xPixels(6, BackEndConstants.messageValueSize * 2),
  w(8, BackEndConstants.messageValueSize),
  h(9, BackEndConstants.messageValueSize),
  rangeMeasure(10, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const JetsonCoordinatePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum JetsonCameraZoomStatusPlacements implements IMessagePlacement {
  zoom(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const JetsonCameraZoomStatusPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum JetsonCrossCalibrationPlacements implements IMessagePlacement {
  yOffset(3, BackEndConstants.messageValueSize * 2),
  xOffset(5, BackEndConstants.messageValueSize * 2),
  range(7, BackEndConstants.messageValueSize * 2),
  calState(9, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const JetsonCrossCalibrationPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum JetsonCurrentRangePlacements implements IMessagePlacement {
  yOffset(3, BackEndConstants.messageValueSize * 2),
  xOffset(5, BackEndConstants.messageValueSize * 2),
  range(7, BackEndConstants.messageValueSize * 2),
  currentRange(9, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const JetsonCurrentRangePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelLoadAckPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelLoadAckPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum CheckRangePlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize),
  manualRange(4, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const CheckRangePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelStartStabPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelStartStabPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelKarnafLoadPlacements implements IMessagePlacement {
  pwmChannel(3, BackEndConstants.messageValueSize),
  pwmLiftAction(7, BackEndConstants.messageValueSize * 2),
  pwmLoaderAction(9, BackEndConstants.messageValueSize * 2),
  pwmLoadActionMid(11, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelKarnafLoadPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelDebugAnglesPlacements implements IMessagePlacement {
  loggerID(3, BackEndConstants.messageValueSize * 2),
  deviceID(5, BackEndConstants.messageValueSize),
  karnafPitch(6, BackEndConstants.messageValueSize * 2),
  fireEnableStatus(8, BackEndConstants.messageValueSize),
  karnafPitchVel(9, BackEndConstants.messageValueSize * 2),
  fireCommandReceive(11, BackEndConstants.messageValueSize),
  fireCommandDone(12, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelDebugAnglesPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmDebugAnglesPlacements implements IMessagePlacement {
  loggerID(3, BackEndConstants.messageValueSize * 2),
  deviceID(5, BackEndConstants.messageValueSize),
  pitchCamera(6, BackEndConstants.messageValueSize * 2),
  pitchDrone(8, BackEndConstants.messageValueSize * 2),
  yawCamera(10, BackEndConstants.messageValueSize * 2),
  yawDrone(12, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const StmDebugAnglesPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafeSwitch1OnPlacements implements IMessagePlacement {
  id(3, BackEndConstants.messageValueSize),
  switchAddress(4, BackEndConstants.messageValueSize),
  status(5, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const StmSafeSwitch1OnPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafeSwitch2OnPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const StmSafeSwitch2OnPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafeSwitchesOffPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const StmSafeSwitchesOffPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafeSwitch2OnPlacements implements IMessagePlacement {
  id(3, BackEndConstants.messageValueSize),
  switchAddress(4, BackEndConstants.messageValueSize),
  status(5, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelSafeSwitch2OnPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafeSwitch1OnPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelSafeSwitch1OnPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelSafeSwitchesOffPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize * 2);

  final int _idx;
  final int _size;

  const AtmelSafeSwitchesOffPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmSafetyTogglePwmCommandPlacements implements IMessagePlacement {
  channel(3, BackEndConstants.messageValueSize),
  channel2(5, BackEndConstants.messageValueSize),
  status(4, BackEndConstants.messageValueSize),
  status2(6, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const StmSafetyTogglePwmCommandPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum StmErrorMessagePlacements implements IMessagePlacement {
  errorNum(3, BackEndConstants.messageValueSize),
  bootTimer(4, BackEndConstants.messageValueSize * 4);

  final int _idx;
  final int _size;

  const StmErrorMessagePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum AtmelErrorMessagePlacements implements IMessagePlacement {
  errorNum(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const AtmelErrorMessagePlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}

enum SafeSwitchReportsPlacements implements IMessagePlacement {
  status(3, BackEndConstants.messageValueSize);

  final int _idx;
  final int _size;

  const SafeSwitchReportsPlacements(this._idx, this._size);

  @override
  int get idx => _idx;

  @override
  int get size => _size;
}
