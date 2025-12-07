import 'dart:typed_data';
import 'package:octavius_message_api/src/domain/models/messages/roomba_messages.dart';
import 'package:octavius_message_api/src/domain/models/messages/atmel_to_pc.dart';
import 'package:octavius_message_api/src/domain/models/messages/pc_to_stm.dart';
import 'package:octavius_message_api/src/domain/models/messages/stm_to_pc.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/domain/models/messages/fallback_message.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';
import 'package:octavius_message_api/src/infastructure/interfaces/i_message.dart';
import 'package:octavius_message_api/src/infastructure/interfaces/i_message_builder.dart';

class MessageBuilder implements IMessageBuilder {
  /// Currently only supports incoming messages due to opcode conflicts
  @override
  IMessage buildMessage({required Uint8List messageData}) {
    IMessage message =
        FallBackMessage(error: BackEndConstants.noMessageCreatedError);
    try {
      int opcode = MessageUtils.getByteFromIndex(
          messageData, UniversalPlacements.opcode);
      switch (opcode) {
        case (OpCodes.stmSystemStatusReply):
          message =
              StmSystemStatusReplyMessage.decode(messageData: messageData);
          break;
        case (OpCodes.stmSafetyStatusReply):
          message =
              StmSafetyStatusReplyMessage.decode(messageData: messageData);
          break;
        case (OpCodes.stmSafeSWAck):
          message = StmSafeSWAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.atmelSafetyStatusReply):
          message =
              AtmelSafetyStatusReplyMessage.decode(messageData: messageData);
          break;
        case (OpCodes.atmelSafeSW2Ack):
          message = AtmelSafeSW2AckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.atmelServosDefaultValuesAssignmentAck):
          message = AtmelServosDefaultValuesAssignmentAckMessage.decode(
              messageData: messageData);
          break;
        case (OpCodes.atmelLoadAck):
          message = AtmelLoadAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.opcodeDebugAngles):
          message = DebugMessage.decode(messageData: messageData);
          break;
        case (OpCodes.safeSwitch1Report):
          message =
              StmSafeSwitch1ReportMessage.decode(messageData: messageData);
          break;
        case (OpCodes.safeSwitch2Report):
          message =
              AtmelSafeSwitch2ReportMessage.decode(messageData: messageData);
          break;
        case (OpCodes.stmErrorMessage):
          message = StmErrorMessage.decode(messageData: messageData);
          break;
        case (OpCodes.atmelErrorMessage):
          message = AtmelErrorMessage.decode(messageData: messageData);
          break;
        case (OpCodes.stmIRMessage):
          message = IRToggleAckMessage.decode(messageData: messageData);
          break;

        case (OpCodes.roombaFireAll):
          message = RoombaFireAllAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.roombaLeft1Fire):
          message = RoombaLeft1FireAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.roombaLeft2Fire):
          message = RoombaLeft2FireAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.roombaRight1Fire):
          message = RoombaRight1FireAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.roombaRight2Fire):
          message = RoombaRight2FireAckMessage.decode(messageData: messageData);
          break;
        case (OpCodes.roombaSafeAll):
          message = RoombaSafeAllAckMessage.decode(messageData: messageData);
          break;
      }
    } on RangeError catch (_) {
      message =
          FallBackMessage(error: BackEndConstants.invalidMessageDataError);
    } catch (e) {
      message = FallBackMessage(error: e.toString());
    }
    return message;
  }
}
