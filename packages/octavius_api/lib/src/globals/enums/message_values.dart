enum MessageBoolean {
  defOn(0x55),
  defOff(0xAA);

  const MessageBoolean(this.value);

  final int value;
}

enum Position {
  none(0xD0),
  parking(0xD7),
  combat(0x7D);

  const Position(this.value);

  final int value;
}

enum WeaponMode {
  safe(0xC),
  arm(0x6),
  loadedSafe(0x9),
  off(0xFF);

  const WeaponMode(this.value);

  final int value;
}

enum GimbalMode {
  idle(0x00),
  relative(0x03),
  stab(0x05),
  tracking(0x06),
  calibration(0x0C);

  const GimbalMode(this.value);

  final int value;
}

enum PwmMode {
  latch(0xFA),
  momentary(0xB6),
  off(0x2E);

  const PwmMode(this.value);

  final int value;
}

enum TrackingStatus {
  off(0xAA),
  trackingOnly(0xB1),
  humanAi(0xC1),
  vehicleAi(0xD1),
  trackingAndHumanAi(0xE1),
  trackingAndVehicleAi(0xF1);

  const TrackingStatus(this.value);

  final int value;
}

enum CalState {
  staticState(0x55),
  dynamicState(0xAA);

  const CalState(this.value);

  final int value;
}

enum Zoom {
  x1(0x01),
  x2(0x02),
  x4(0x04);

  const Zoom(this.value);

  final int value;
}

enum StmSafeSWValues {
  portAddress(0x40020800);

  const StmSafeSWValues(this.value);

  final int value;
}
