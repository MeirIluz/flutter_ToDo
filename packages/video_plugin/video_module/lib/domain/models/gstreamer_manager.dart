import 'dart:async';

import 'dart:ffi';

import 'package:event_bus/event_bus.dart';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:video_module/global/consts/consts_string.dart';
import 'package:video_module/global/utils/utils.dart';
import 'package:video_module/infrastructure/events/events.dart';
import 'package:video_module/infrastructure/interface/ivideo_stream_manager.dart';

import 'package:video_module/global/consts/consts.dart';
import 'package:video_module/infrastructure/interface/igstreamer_handler.dart';

import 'gstreamer_element.dart';
import 'image_data.dart';

typedef NativeGstLaunchFunction = Pointer<Void> Function(Pointer<Utf8> x);
typedef GstreamerCallbackVideo = Void Function(void);
typedef DartImageCallbackPrototypeNative = Int32 Function(
    Pointer<Uint8>, Int32, Int32, Pointer<Utf8>);
typedef DartImageCallbackPrototype = int Function(
    Pointer<Uint8>, int, int, Pointer<Utf8>);

class GstreamerManager implements IVideoStreamManager {
  final EventBus _eventBus;
  final IGstreamerHandler _iGstreamerHandler;
  final StreamController<ImageData> _imageDataStreamController;
  late String _streamSource;
  late GstElement _appSink;
  late Timer _timerPullSample;
  late Pointer<Uint8> _imageBufferPtr;
  final ImageData _imageData = ImageData(0, 0, Uint8List(Consts.bufferMaxSize));
  final int _id;
  final Arena _arenaAllocator = Arena();

  GstreamerManager(this._id)
      : _iGstreamerHandler = GetIt.I.get(),
        _eventBus = GetIt.I.get(),
        _imageDataStreamController = StreamController<ImageData>.broadcast();

  @override
  Stream<ImageData> get dataStream => _imageDataStreamController.stream;

  @override
  void launchConnection(String streamSource) {
    _streamSource = streamSource;
    _appSink = _iGstreamerHandler.init(_streamSource);
    _connect();
  }

  @override
  void closeConnection() {
    _timerPullSample.cancel();
    _iGstreamerHandler.close();
  }

  @override
  void restartConnection() {
    _iGstreamerHandler.close();
    launchConnection(_streamSource);
  }

  void _connect() {
    int reconnectCounter = 0;
    _timerPullSample = Timer.periodic(
        const Duration(milliseconds: Consts.pullSampleDuration), (Timer timer) {
      if (_pullSample(_appSink)) {
        reconnectCounter = 0;
        _imageDataStreamController.sink.add(_imageData);
      } else {
        reconnectCounter++;
        if (reconnectCounter ==
            Consts.reconnectTimeoutFactor * Consts.pullSampleDuration) {
          _eventBus.fire(LostConnectionEvent(_id));
          timer.cancel();
          return;
        }
      }
    });
  }

  bool _pullSample(GstElement _appSink) {
    var nativeLib = Utils.getDynamicLibraryGst();
    var pullSampleFunctionPtr = nativeLib.lookupFunction<
        Pointer<Void> Function(Pointer<Void>),
        Pointer<Void> Function(
            Pointer<Void>)>(ConstsString.nativeGstPullSampleFunction);
    var releaseSampleFunctionPtr = nativeLib.lookupFunction<
        Void Function(Pointer<Void>),
        void Function(
            Pointer<Void>)>(ConstsString.nativeGstSampleReleaseFunction);
    var sampleWidthFunctionPtr = nativeLib.lookupFunction<
        Int32 Function(Pointer<Void>),
        int Function(Pointer<Void>)>(ConstsString.nativeGstSampleWidthFunction);
    var sampleHeightFunctionPtr = nativeLib.lookupFunction<
        Int32 Function(Pointer<Void>),
        int Function(
            Pointer<Void>)>(ConstsString.nativeGstSampleHeightFunction);
    var sampleBufferFunctionPtr = nativeLib.lookupFunction<
        Pointer<Uint8> Function(Pointer<Void>, Pointer<Uint8>),
        Pointer<Uint8> Function(Pointer<Void>,
            Pointer<Uint8>)>(ConstsString.nativeGstSampleBufferFunction);

    Pointer<Void> sample = pullSampleFunctionPtr(_appSink.nativePtr);
    if (sample == nullptr) {
      return false;
    }
    _imageData.width = sampleWidthFunctionPtr(sample);
    _imageData.height = sampleHeightFunctionPtr(sample);
    var imageSize = _imageData.width * _imageData.height * 4;
    _imageBufferPtr = _arenaAllocator.allocate<Uint8>(imageSize);
    sampleBufferFunctionPtr(sample, _imageBufferPtr);

    _imageData.buffer
        .setRange(0, imageSize, _imageBufferPtr.asTypedList(imageSize));

    _arenaAllocator.releaseAll(reuse: true);
    releaseSampleFunctionPtr(sample);
    return true;
  }
}
