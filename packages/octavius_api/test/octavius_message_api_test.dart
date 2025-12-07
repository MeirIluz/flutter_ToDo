import "package:octavius_message_api/octavius_message_api.dart";
import "package:octavius_message_api/src/globals/util/message_utils.dart";
import "package:test/test.dart";

void main() {
  // group("Messages", () {
  //   test("test on StmSafeSWMessage.encode() (full)", () {
  //     // Arrange
  //     StmSafeSWMessage message = StmSafeSWMessage.encode(
  //         portAddress: StmSafeSWValues.portAddress.value,
  //         pinNumber: 5,
  //         valueForPort: MessageBoolean.defOn.value);

  //     // Act
  //     int crc = message.signature;
  //     int address = message.address;
  //     int opcode = message.opcode;
  //     int portAddress = message.portAddress;
  //     int pinNumber = message.pinNumber;
  //     int valueForPort = message.valueForPort;

  //     // Assert
  //     expect(crc, MessageUtils.getCrc(message.buffer.asUint8List()));
  //     expect(address, Addresses.pcToStm);
  //     expect(opcode, OpCodes.stmSafeSW);
  //     expect(portAddress, StmSafeSWValues.portAddress);
  //     expect(pinNumber, 5);
  //     expect(valueForPort, MessageBoolean.defOn);
  //   });
  //   test("test on StmSafetyStatusRequestMessage.encode() (full)", () {
  //     // Arrange
  //     StmSafetyStatusRequestMessage message =
  //         StmSafetyStatusRequestMessage.encode();

  //     // Act
  //     int crc = message.signature;
  //     int address = message.address;
  //     int opcode = message.opcode;

  //     // Assert
  //     expect(crc, MessageUtils.getCrc(message.buffer.asUint8List()));
  //     expect(address, Addresses.pcToStm);
  //     expect(opcode, OpCodes.stmSafetyStatusRequest);
  //   });
  // });
}
