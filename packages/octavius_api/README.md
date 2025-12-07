<img src="" width="120" />

A package for encoding, decoding and utilizing Octavius messages in a user friendly, high-level way.

Instead of reading and writing byte values directly, you now interface with messages using this high-level package.

## Table of Contents

- [Getting started](#getting-started)
- [Usage](#usage)
  - [Decode anonymous message](#decode-anonymous-message)
  - [Decode specific message](#decode-specific-message)
  - [Encode message](#encode-message)
  - [Access message field](#access-message-field)
  - [Downcast anonymous message](#downcast-anonymous-message)
  - [Check message authenticity](#check-message-authenticity)
- [Messages](#messages)
- [Adding a message](#adding-a-message)
  - [Add the opcode](#add-the-opcode)
  - [Add the values](#add-the-values)
  - [Add the placements](#add-the-placements)
- [Implement the message class](#implement-the-message-class)
- [Naming Convention](#naming-convention)

#



## Getting Started
### Installation
To get started, go to your `pubspec.yaml` file and define a new dependency under the `dependencies` tag
```yml
dependencies:
  octavius_message_api:
    git:
      url: https://bitbucket.org/yf-software-dev/octavius_message_api
```
### Adding the snippets to VSCode
Open your command palatte (<kbd>ctrl</kbd> + <kbd>shift</kbd> + <kbd>p</kbd>) and type `snippets config`, your first option should then be `Snippets: Configure User Snippets`. Select that and then select `dart.json`. Paste the contents of `/snippets/snippets.json` into `dart.json` and save. After that you should have the snippets working in VSCode
#

## Usage

### Decode an anonymous message
When you don't know the type of message you're decoding you use the `MessageBuilder` class to build the message from a provided `Uint8List` message data.
```dart
Uint8List messageData = ... // Uint8List message data of some message

MessageBuilder messageBuilder = MessageBuilder();

IMessage decodedMessage =
  messageBuilder.buildMessage(messageData: messageData);
```
*Note: This only works for incoming messages at the moment*

### Decode a specific message
```dart
Uint8List messageData = ... // Uint8List message data of ARM PWM command

AtmelArmPwmCommandMessage armPwmCommandMessage =
  AtmelArmPwmCommandMessage.decode(messageData: messageData);
```
*Note: prefer a direct decode over `MessageBuilder#buildMessage` where possible.*

### Encode a message
When encoding a message, choose the class representing your message of choise, for example `StmUserControlMessage` and use the `encode` constructor.
```dart
StmUserControlMessage userControlMessage = StmUserControlMessage.encode(
  xSpeedDir: 1958, // int_16 input
  ySpeedDir: -1958, // int_16 input
  position: StmUserControlValues.parking,
  ledEnable: StmUserControlValues.defOff
);
```

### Access a message field
```dart
JetsonCoordinateMessage coordinateMessage = ... // A Jetson COORDINATE message obtained in some arbitrary way

int trackingStatus = coordinateMessage.trackingStatus; // get field

coordinateMessage.trackingStatus = JetsonCoordinateValues.humanAi; // set field
```

### Downcast an anonymous message
```dart
IMessage decodedMessage = ... // An anonymous message obtained in some arbitrary way

if (decodedMessage is AtmelSafetyStatusReplyMessage) {
  ...
} else if (decodedMessage is ...) {
  ...
} else if (decodedMessage is FallBackMessage) {
  throw decodedMessage.error;
}
```
Note: when the message data is invalid the messages will automatically be decoded into `FallBackMessage`

### Check message authenticity
```dart
JetsonCoordinateMessage coordinateMessage = ... // A Jetson COORDINATE message obtained in some arbitrary way

if (coordinateMessage.isAuthentic()) {
  ...
}
```

*__Note: Unauthentic messages work normally without logging anything into the console, so make sure to check their authenticity if you need them to be authentic__*

### Comparing a message field to a value
```dart
StmSystemStatusReplyMessage systemStatusReplyMessage = ... // A STM system status reply message obtained in some arbitrary way

if (systemStatusReplyMessage.weaponMode == WeaponModes.arm) {
  ...
}
```
*Note: see a list of message value classes [here]()*

#

## Messages


|Message|Attributes|Name In Code|Address|
|:-|:-|:-|:------|
|Safe SW Enable/Disable (SLIDER)|• portAddress<br>• pinNumber<br>• valueForPort|StmSafeSWMessage|PC → STM|
|Safety Status Request||StmSafetyStatusRequestMessage|PC → STM|
|User Control|• xSpeedDir<br>• ySpeedDir<br>• position<br>• ledEnable|StmUserControlMessage|PC → STM|
|System Status Reply|• angleYaw<br>• anglePitch<br>• weaponMode<br>• gimbleMode<br>• mainVoltage<br>• bulletCount<br>• range<br>• ledStatus<br>• infoMsg|StmSystemStatusReplyMessage|STM → PC|
|Safety Status Reply|• safeVoltage<br>• middleVoltage|StmSafetyStatusReplyMessage|STM → PC|
|Safe SW Enable/Disable (SLIDER) - ACK|• status|StmSafeSWAckMessage|STM → PC|
|ARM PWM Command|• pwmChannel<br>• mode<br>• pwmArm<br>• imuStartOp|AtmelArmPwmCommandMessage|PC → ATMEL|
|FIRE PWM Command|• pwmChannel<br>• mode<br>• pwmFire|AtmelFirePwmCommandMessage|PC → ATMEL|
|LOAD PWM Command|• pwmChannel1<br>• pwmChannel2<br>• mode<br>• pwmLoadClose|AtmelLoadPwmCommandMessage|PC → ATMEL|
|Servos default Values assignment|• pwmChannel<br>• pwmSafe<br>• timeOperationSafeHigh<br>• pwmHighTolerance<br>• timeOperationSafeLow<br>• pwmLowTolerance|AtmelServosDefaultValuesAssignmentMessage|PC → ATMEL|
|Weapon Setup Command|• loadState<br>• bulletCount|AtmelWeaponSetupCommandMessage|PC → ATMEL|
|Safe SW2 Enable/Disable (SLIDER)|• piNumber<br>• valueForPort<br>• lidarEnable|AtmelSafeSW2Message|PC → ATMEL|
|Safety Status Request||AtmelSafetyStatusRequestMessage|PC → ATMEL|
|Safety Status Reply|• safeVoltage<br>• middleVoltage|AtmelSafetyStatusReplyMessage|ATMEL → PC|
|Safe SW2 Enable/Disable ACK|• status|AtmelSafeSW2AckMessage|ATMEL → PC|
|Servos default Values assignment - ACK|• pwmChannel<br>• pwmSafe<br>• timeOperationSafeHigh<br>• pwmHighTolerance<br>• timeOperationSafeLow<br>• pwmLowTolerance|AtmelServosDefaultValuesAssignmentAckMessage|ATMEL → PC|
|COORDINATE|• trackingStatus<br>• yPixels<br>• xPixels<br>• w<br>• h<br>• rangeMeasure|JetsonCoordinateMessage|PC → JETSON|
|Camera Zoom Status|• zoom<br>|JetsonCameraZoomStatus|PC → JETSON|
|CROSS CALIBRATION|• yOffset<br>• xOffset<br>• range<br>• calState<br>|JetsonCrossCalibrationMessage|PC → JETSON|
#

## Message Values
|Class|Values|
|:-|:-|
MessageBoolean|   defOn = 0x55<br> defOff = 0xAA<br>
Position|   none = 0xD0<br> parking = 0xD7<br> combat = 0x7D<br>
WeaponMode|   safe = 0x09<br> arm = 0x06<br>
GimbalMode|   idle = 0x00<br> relative = 0x03<br> stab = 0x05<br> tracking = 0x06<br> calibration = 0x0C<br>
Mode|   latch = 0xFA<br> momentary = 0xB6<br> off = 0x2E<br>
TrackingStatus|   off = 0xAA<br> trackingOnly = 0xB1<br> humanAi = 0xC1<br> vehicleAi = 0xD1<br> trackingAndHumanAi = 0xE1<br> trackingAndVehicleAi = 0xF1<br>
CalState|   staticState = 0x55<br> dynamicState = 0xAA<br>
Zoom|   x1 = 0x01<br> x2 = 0x02<br> x4 = 0x04<br>
StmSafeSWValues|   portAddress = 524864<br>




## Adding a message
To add a message simply follow these 3 simple steps:

### Add the opcode
go to `lib\src\globals\constants\constants.dart` and add it to the `OpCodes` class as a constant.
```dart
static const int stmSystemStatusReply = 0xF0;
``` 
*Use the snippet `octavius_opcode` to generate this code automatically*

### Add the values
go to `lib\src\globals\constants\message_values.dart` and create a new value category class (or multiple classes if you have multiple categories) similar to `WeaponMode` and `Position`, and in it put your values. Or alternatively put it in existing category classes that your values fit in.
```dart
class TrackingStatus {
  static const int off = 0xAA;
  static const int trackingOnly = 0xB1;
  static const int humanAi = 0xC1;
  static const int vehicleAi = 0xD1;
  static const int trackingAndHumanAi = 0xE1;
  static const int trackingAndVehicleAi = 0xF1;
}
```


### Add the placements
Each field in a message has it's own placement in the byte array. To add those placements go to `lib\src\globals\enums\index_enums.dart` and create a new enum that implements `IMessagePlacement` containing the placement of each field. For example `User Control` has the fields `xSpeedDir ySpeedDir position ledEnable`.
```dart
enum JetsonCrossCalibrationPlacements implements IMessagePlacement {
  xOffset(3, BackEndConstants.messageValueSize * 2),
  yOffset(5, BackEndConstants.messageValueSize * 2),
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
```
*Use the snippet `octavius_indexes` to create the enum structure and then `octavius_placement` to create the individual values*

## Implement the message class
Go to `lib\src\domain\models\messages` and in it choose the file that fits your message's address. For example if your message is PC to STM go to `pc_to_stm.dart`. In it create a new class with the name according to the [message class naming convention](#naming-convention)
```dart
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
```
*Use the snippet `octavius_message_*` to create the message class automatically (\* is the amount of fields in your message for example: `octavius_message_3` in the above case)*

## Naming Convention
Type|Covention
:-|:-
Message class|\<address> + \<message_name> + Message = `StmSomethingMessage`
Values class|\<address> + \<message_name> + Values = `StmSomethingValues`
Placement enum|\<address> + \<message_name> + Placements = `StmSomethingPlacements`
Opcode|\<address> + \<message_name> = `stmSomething`
Address|\<address1> + To + <address2> = `StmToPc`
Fields & Values| The name of the field in the protocol as lowerCamelCase