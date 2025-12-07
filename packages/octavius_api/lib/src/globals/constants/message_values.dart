class MessageBoolean {
  static const int defOn = 0x55;
  static const int defOff = 0xAA;
}

class Position {
  static const int none = 0xD0;
  static const int parking = 0xD7;
  static const int combat = 0x7D;
}

class WeaponMode {
  static const int safe = 0x09;
  static const int arm = 0x06;
}

class GimbalMode {
  static const int idle = 0x00;
  static const int relative = 0x03;
  static const int stab = 0x05;
  static const int tracking = 0x06;
  static const int calibration = 0x0C;
}

class Mode {
  static const int latch = 0xFA;
  static const int momentary = 0xB6;
  static const int off = 0x2E;
}

class TrackingStatus {
  static const int off = 0xAA;
  static const int trackingOnly = 0xB1;
  static const int humanAi = 0xC1;
  static const int vehicleAi = 0xD1;
  static const int trackingAndHumanAi = 0xE1;
  static const int trackingAndVehicleAi = 0xF1;
}

class CalState {
  static const int staticState = 0x55;
  static const int dynamicState = 0xAA;
}

class Zoom {
  static const int x1 = 0x01;
  static const int x2 = 0x02;
  static const int x4 = 0x04;
}

class StmSafeSWValues {
  static const int portAddress = 524864;
}
