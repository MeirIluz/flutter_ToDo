import 'dart:typed_data';

import 'package:octavius_message_api/src/domain/models/base_messages/message_base.dart';
import 'package:octavius_message_api/src/globals/constants/constants.dart';
import 'package:octavius_message_api/src/globals/enums/placement_enums.dart';
import 'package:octavius_message_api/src/globals/util/message_utils.dart';

class JetsonCameraZoomStatusMessage extends MessageBase {
  static const int _address = Addresses.pcToJetson;
  static const int _opcode = OpCodes.jetsonCameraZoomStatus;
  late int _zoom;

  JetsonCameraZoomStatusMessage.encode({required int zoom})
      : _zoom = zoom,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(JetsonCameraZoomStatusPlacements.zoom, _zoom);
    initSignature();
  }

  JetsonCameraZoomStatusMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _zoom =
        getMessageByteValue(messageData, JetsonCameraZoomStatusPlacements.zoom);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get zoom => _zoom;

  set zoom(int newZoom) {
    _zoom = newZoom;
    setMessageByteValue(JetsonCameraZoomStatusPlacements.zoom, newZoom);
  }

  @override
  String toString() {
    return "${BackEndConstants.jetsonCameraZoomStatusMessageDescription}: ${buffer.asUint8List()}";
  }
}

class JetsonCoordinateMessage extends MessageBase {
  static const int _address = Addresses.pcToJetson;
  static const int _opcode = OpCodes.jetsonCoordinate;
  late int _trackingStatus;
  late int _yPixels;
  late int _xPixels;
  late int _w;
  late int _h;
  late int _rangeMeasure;

  JetsonCoordinateMessage.encode(
      {required int trackingStatus,
      required int yPixels,
      required int xPixels,
      required int w,
      required int h,
      required int rangeMeasure})
      : _trackingStatus = trackingStatus,
        _yPixels = yPixels,
        _xPixels = xPixels,
        _w = w,
        _h = h,
        _rangeMeasure = rangeMeasure,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(
        JetsonCoordinatePlacements.trackingStatus, _trackingStatus);
    setMessageByteValue(JetsonCoordinatePlacements.yPixels, _yPixels);
    setMessageByteValue(JetsonCoordinatePlacements.xPixels, _xPixels);
    setMessageByteValue(JetsonCoordinatePlacements.w, _w);
    setMessageByteValue(JetsonCoordinatePlacements.h, _h);
    setMessageByteValue(JetsonCoordinatePlacements.rangeMeasure, _rangeMeasure);
    initSignature();
  }

  JetsonCoordinateMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _trackingStatus = getMessageByteValue(
        messageData, JetsonCoordinatePlacements.trackingStatus);
    _yPixels =
        getMessageByteValue(messageData, JetsonCoordinatePlacements.yPixels);
    _xPixels =
        getMessageByteValue(messageData, JetsonCoordinatePlacements.xPixels);
    _w = getMessageByteValue(messageData, JetsonCoordinatePlacements.w);
    _h = getMessageByteValue(messageData, JetsonCoordinatePlacements.h);
    _rangeMeasure = getMessageByteValue(
        messageData, JetsonCoordinatePlacements.rangeMeasure);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get rangeMeasure => _rangeMeasure;

  int get trackingStatus => _trackingStatus;

  int get yPixels => _yPixels;

  int get xPixels => _xPixels;

  int get w => _w;

  int get h => _h;

  set rangeMeasure(int newRangeMeasure) {
    _rangeMeasure = newRangeMeasure;
    setMessageByteValue(
        JetsonCoordinatePlacements.rangeMeasure, newRangeMeasure);
  }

  set trackingStatus(int newTrackingStatus) {
    _trackingStatus = newTrackingStatus;
    setMessageByteValue(
        JetsonCoordinatePlacements.trackingStatus, newTrackingStatus);
  }

  set yPixels(int newYPixels) {
    _yPixels = newYPixels;
    setMessageByteValue(JetsonCoordinatePlacements.yPixels, newYPixels);
  }

  set xPixels(int newXPixels) {
    _xPixels = newXPixels;
    setMessageByteValue(JetsonCoordinatePlacements.xPixels, newXPixels);
  }

  set w(int newW) {
    _w = newW;
    setMessageByteValue(JetsonCoordinatePlacements.w, newW);
  }

  set h(int newH) {
    _h = newH;
    setMessageByteValue(JetsonCoordinatePlacements.h, newH);
  }

  @override
  String toString() {
    return "${BackEndConstants.jetsonCoordinateMessageDescription}: ${buffer.asUint8List()}";
  }
}

class JetsonCrossCalibrationMessage extends MessageBase {
  static const int _address = Addresses.pcToJetson;
  static const int _opcode = OpCodes.jetsonCrossCalibration;
  late int _yOffset;
  late int _xOffset;
  late int _range;
  late int _calState;

  JetsonCrossCalibrationMessage.encode(
      {required int yOffset,
      required int xOffset,
      required int range,
      required int calState})
      : _yOffset = yOffset,
        _xOffset = xOffset,
        _range = range,
        _calState = calState,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(JetsonCrossCalibrationPlacements.yOffset, _yOffset);
    setMessageByteValue(JetsonCrossCalibrationPlacements.xOffset, _xOffset);
    setMessageByteValue(JetsonCrossCalibrationPlacements.range, _range);
    setMessageByteValue(JetsonCrossCalibrationPlacements.calState, _calState);
    initSignature();
  }

  JetsonCrossCalibrationMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _yOffset = getMessageByteValue(
        messageData, JetsonCrossCalibrationPlacements.yOffset);
    _xOffset = getMessageByteValue(
        messageData, JetsonCrossCalibrationPlacements.xOffset);
    _range = getMessageByteValue(
        messageData, JetsonCrossCalibrationPlacements.range);
    _calState = getMessageByteValue(
        messageData, JetsonCrossCalibrationPlacements.calState);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get yOffset => _yOffset;

  int get xOffset => _xOffset;

  int get range => _range;

  int get calState => _calState;

  set yOffset(int newYOffset) {
    _yOffset = newYOffset;
    setMessageByteValue(JetsonCrossCalibrationPlacements.yOffset, newYOffset);
  }

  set xOffset(int newXOffset) {
    _xOffset = newXOffset;
    setMessageByteValue(JetsonCrossCalibrationPlacements.xOffset, newXOffset);
  }

  set range(int newRange) {
    _range = newRange;
    setMessageByteValue(JetsonCrossCalibrationPlacements.range, newRange);
  }

  set calState(int newCalState) {
    _calState = newCalState;
    setMessageByteValue(JetsonCrossCalibrationPlacements.calState, newCalState);
  }

  @override
  String toString() {
    return "${BackEndConstants.jetsonCrossCalibrationMessageDescription}: ${buffer.asUint8List()}";
  }
}

class JetsonCurrentRangeMessage extends MessageBase {
  static const int _address = Addresses.pcToJetson;
  static const int _opcode = OpCodes.jetsonCurrentRange;
  late int _yOffset;
  late int _xOffset;
  late int _range;
  late int _currentRange;

  JetsonCurrentRangeMessage.encode(
      {required int yOffset,
      required int xOffset,
      required int range,
      required int currentRange})
      : _yOffset = yOffset,
        _xOffset = xOffset,
        _range = range,
        _currentRange = currentRange,
        super(address: _address, opcode: _opcode) {
    MessageUtils.fillGenericByteData(_address, _opcode, buffer);
    setMessageByteValue(JetsonCurrentRangePlacements.yOffset, _yOffset);
    setMessageByteValue(JetsonCurrentRangePlacements.xOffset, _xOffset);
    setMessageByteValue(JetsonCurrentRangePlacements.range, _range);
    setMessageByteValue(
        JetsonCurrentRangePlacements.currentRange, _currentRange);
    initSignature();
  }

  JetsonCurrentRangeMessage.decode({required Uint8List messageData})
      : super(address: _address, opcode: _opcode) {
    _yOffset =
        getMessageByteValue(messageData, JetsonCurrentRangePlacements.yOffset);
    _xOffset =
        getMessageByteValue(messageData, JetsonCurrentRangePlacements.xOffset);
    _range =
        getMessageByteValue(messageData, JetsonCurrentRangePlacements.range);
    _currentRange = getMessageByteValue(
        messageData, JetsonCurrentRangePlacements.currentRange);
    buffer.asUint8List().setAll(0, messageData);
    initSignature();
  }

  int get yOffset => _yOffset;

  int get xOffset => _xOffset;

  int get range => _range;

  int get currentRange => _currentRange;

  set yOffset(int newyOffset) {
    _yOffset = newyOffset;
    setMessageByteValue(JetsonCurrentRangePlacements.yOffset, newyOffset);
  }

  set xOffset(int newxOffset) {
    _xOffset = newxOffset;
    setMessageByteValue(JetsonCurrentRangePlacements.xOffset, newxOffset);
  }

  set range(int newrange) {
    _range = newrange;
    setMessageByteValue(JetsonCurrentRangePlacements.range, newrange);
  }

  set currentRange(int newcurrentRange) {
    _currentRange = newcurrentRange;
    setMessageByteValue(
        JetsonCurrentRangePlacements.currentRange, newcurrentRange);
  }

  @override
  String toString() {
    return "${BackEndConstants.jetsonCurrentRangeMessageDescription}: ${buffer.asUint8List()}";
  }
}
