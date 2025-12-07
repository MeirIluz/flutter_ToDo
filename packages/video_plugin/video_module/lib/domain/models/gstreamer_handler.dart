import 'dart:ffi';
import 'package:ffi/ffi.dart';

import 'package:video_module/domain/models/gstreamer_element.dart';
import 'package:video_module/global/consts/consts_string.dart';
import 'package:video_module/global/consts/enums.dart';
import 'package:video_module/global/utils/utils.dart';

import '../../infrastructure/interface/igstreamer_handler.dart';

typedef NativeGstLaunchFunction = Pointer<Void> Function(Pointer<Utf8> x);
typedef GstreamerCallbackVideo = Void Function(void);
typedef DartImageCallbackPrototypeNative = Int32 Function(
    Pointer<Uint8>, Int32, Int32, Pointer<Utf8>);
typedef DartImageCallbackPrototype = int Function(
    Pointer<Uint8>, int, int, Pointer<Utf8>);

class GstreamerHandler implements IGstreamerHandler {
  late GstElement _gstPipeLine;

  @override
  GstElement init(String streamSource) {
    GstElement appsink;
    _gstPipeLine = _parseLaunch(streamSource);
    _setElementState(_gstPipeLine, GstreamerState.playing.index);
    appsink = _getAppSinkByName(_gstPipeLine, ConstsString.appSinkName);

    return appsink;
  }

  @override
  void close() {
    _setElementState(_gstPipeLine, GstreamerState.nullState.index);
  }

  GstElement _parseLaunch(String streamSource) {
    var nativeLib = Utils.getDynamicLibraryGst();
    var gstLaunch = nativeLib.lookupFunction<NativeGstLaunchFunction,
        NativeGstLaunchFunction>(ConstsString.nativeGstParseLaunchFunction);

    var nativeCmd = streamSource.toNativeUtf8();
    return GstElement(nativePtr: gstLaunch(nativeCmd));
  }

  void _setElementState(GstElement element, int state) {
    var nativeLib = Utils.getDynamicLibraryGst();
    var gstSetElementState = nativeLib.lookupFunction<
        Void Function(Pointer<Void>, Int16),
        void Function(
            Pointer<Void>, int)>(ConstsString.nativeGstElementSetStateFunction);

    gstSetElementState(element.nativePtr, state);
  }

  GstElement _getAppSinkByName(GstElement element, String sinkname) {
    var nativeLib = Utils.getDynamicLibraryGst();
    var gstSignalConnect = nativeLib.lookupFunction<
        Pointer<Void> Function(Pointer<Void>, Pointer<Utf8>),
        Pointer<Void> Function(Pointer<Void>,
            Pointer<Utf8>)>(ConstsString.nativeGstGetAppSinkByNameFunction);

    return GstElement(
        nativePtr:
            gstSignalConnect(element.nativePtr, sinkname.toNativeUtf8()));
  }
}
