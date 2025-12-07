class BackEndConstants {
  static const int messageDataLength = 16;
  static const int messageValueSize = 8;
  static const int fallBackMessageAddress = 0;
  static const int fallBackMessageOpcode = 0;
  static const int portAddresslength = 4;
  static const int uint8Zero = 0x00;
  static const String noMessageCreatedError = "No message was created";
  static const String invalidMessageDataError =
      "Invalid message data. Message data should always be of type Uint8List and exactly 16 bytes long.";
  static const String invalidPlacementSizeError =
      "You can't write a single bit of data containing more than 4 bytes into a message";
  static const String fallBackMessageDescription =
      "FallBackMessage object was created with error";
  static const String stmSafeSWMessageDescription = "stmSafeSW Message";
  static const String stmSafetyStatusRequestMessageDescription =
      "stmSafetyStatusRequest Message";
  static const String stmUserControlMessageDescription =
      "stmUserControl Message";
  static const String stmSystemStatusReplyMessageDescription =
      "stmSystemStatusReply Message";
  static const String stmSafetyStatusReplyMessageDescription =
      "stmSafetyStatusReply Message";
  static const String stmSafeSWAckMessageDescription = "stmSafeSWAck Message";
  static const String atmelArmPwmCommandMessageDescription =
      "atmelArmPwm Message";
  static const String atmelFirePwmCommandMessageDescription =
      "atmelFirePwm Message";
  static const String atmelLoadPwmCommandMessageDescription =
      "atmelLoadPwm Message";
  static const String atmelServosDefaultValuesAssignmentMessageDescription =
      "atmelServosDefaultValuesAssignment Message";
  static const String atmelWeaponSetupCommandMessageDescription =
      "atmelWeaponSetupCommand Message";
  static const String atmelSafeSW2MessageDescription = "atmelSafeSW2 Message";
  static const String atmelSafetyStatusRequestMessageDescription =
      "atmelSafetyStatusRequest Message";
  static const String atmelSafetyStatusReplyMessageDescription =
      "atmelSafetyStatusReply Message";
  static const String atmelSafeSW2AckMessageDescription =
      "atmelSafeSW2Ack Message";
  static const String atmelLoadOperationAckMessageDescription =
      "atmelLoadOperationAck Message";
  static const String atmelServosDefaultValuesAssignmentAckMessageDescription =
      "atmelServosDefaultValuesAssignmentAck Message";
  static const String jetsonCoordinateMessageDescription =
      "jetsonCoordinate Message";
  static const String jetsonCameraZoomStatusMessageDescription =
      "jetsonCameraZoomStatus Message";
  static const String jetsonTrackingStatusAckMessageDescription =
      "jetsonTrackingStatusAck Message";
  static const String jetsonCrossCalibrationMessageDescription =
      "jetsonCrossCalibration Message";
  static const String jetsonCurrentRangeMessageDescription =
      "jetsonCurrentRange Message";
  static const String atmelSafetyTogglePwmCommandMessageDescription =
      "atmelSafetyTogglePwmCommandMessageDescription Message";
  static const String atmelLoadAckMessageDescription =
      "atmelLoadAckMessageMessageDescription Message";
  static const String stmCheckRangeMessageDescription =
      "stmCheckRangeMessageDescription Message";
  static const String atmelStartStabMessageDescription =
      "atmelStartStabMessageDescription Message";
  static const String atmelStartAimCalibMessageDescription =
      "atmelStartAimCalibMessageDescription Message";
  static const String atmelKarnafDischargeMessageDescription =
      "atmelKarnafDischargeDescription Message";
  static const String atmelKarnafLoadMessageDescription =
      "atmelKarnafLoadDescription Message";
  static const String debugAngleMessageDescription =
      "debugAngleMessageDescription Message";
  static const String stmSafeSwitch1OnMessageDescription =
      "stmSafeSwitch1MessageDescription Message";
  static const String stmSafeSwitch2OnMessageDescription =
      "stmSafeSwitch2MessageDescription Message";
  static const String stmSafeSwitchesOffMessageDescription =
      "stmSafeSwitchesOffMessageDescription Message";
  static const String atmelSafeSwitch1OnMessageDescription =
      "stmSafeSwitch1MessageDescription Message";
  static const String atmelSafeSwitch2OnMessageDescription =
      "stmSafeSwitch2MessageDescription Message";
  static const String atmelSafeSwitchesOffMessageDescription =
      "stmSafeSwitchesOffMessageDescription Message";
  static const String atmelSafeSwitch2ReportMessageDescription =
      "atmelSafeSwitch2ReportMessageDescription Message";
  static const String stmSafeSwitch1ReportMessageDescription =
      "stmSafeSwitch1ReportMessageDescription Message";
  static const String atmelOpenSafetyMessageMessageDescription =
      "atmelOpenSafetyMessageDescription Message";
  static const String stmErrorMessageDescription =
      "stmErrorMessageDescription Message";
  static const String atmelErrorMessageDescription =
      "atmelErrorMessageDescription Message";
}

class OctaviusConstants {
  static const int startByte = 0x4B;
  static const int stmSwitch1SwitchAddress = 0x69;
  static const int atmelSwitch2SwitchAddress = 0x96;
}

class Addresses {
  static const int pcToStm = 0x2A;
  static const int stmToPc = 0x19;
  static const int pcToAtmel = 0x66;
  static const int atmelToPc = 0x19;
  static const int pcToJetson = 0x78;
  static const int jetsonToPc = 0x78;
}

class OpCodes {
  static const int stmSafeSW = 0x20;
  static const int stmSafetyStatusRequest = 0x50;
  static const int stmUserControl = 0x60;
  static const int stmSystemStatusReply = 0xF0;
  static const int stmSafetyStatusReply = 0x50;
  static const int stmSafeSWAck = 0x20;
  static const int atmelArmPwmCommand = 0x24;
  static const int atmelFirePwmCommand = 0x28;
  static const int atmelLoadPwmCommand = 0x26;
  static const int atmelServosDefaultValuesAssignment = 0x34;
  static const int atmelWeaponSetupCommand = 0x39;
  static const int atmelSafeSW2 = 0x30;
  static const int atmelSafetyStatusRequest = 0x7E;
  static const int atmelSafetyStatusReply = 0x7E;
  static const int atmelSafeSW2Ack = 0x30;
  static const int atmelLoadOperationAck = 0x48;
  static const int atmelServosDefaultValuesAssignmentAck = 0x34;
  static const int jetsonCoordinate = 0x7C;
  static const int jetsonCameraZoomStatus = 0x7E;
  static const int jetsonCrossCalibration = 0x7D;
  static const int jetsonCurrentRange = 0x7B;
  static const int atmelSafetyTogglePwmCommandArm = 0x32;
  static const int atmelSafetyTogglePwmCommandSafe = 0x34;
  static const int atmelLoadAck = 0x48;
  static const int checkRange = 0x7C;
  static const int atmelStartStab = 0xD6;
  static const int atmelStartAimCalib = 0x4A;
  static const int atmelKarnafDischarge = 0x38;
  static const int atmelKarnafLoad = 0x36;
  static const int opcodeDebugAngles = 0x02;
  static const int safeSwitch1On = 0x40;
  static const int safeSwitch2On = 0x30;
  static const int safeSwitchesOff = 0x69;
  static const int safeSwitch2Report = 0x95;
  static const int safeSwitch1Report = 0x85;
  static const int atmelOpenSafety = 0x32;
  static const int stmErrorMessage = 0x72;
  static const int atmelErrorMessage = 0xB2;
  static const int stmIRMessage = 0xE2;
  static const int roombaRight1Fire = 0xC6;
  static const int roombaRight2Fire = 0x6C;
  static const int roombaLeft1Fire = 0x94;
  static const int roombaLeft2Fire = 0x49;
  static const int roombaFireAll = 0x45;
  static const int roombaSafeAll = 0x54;
}
