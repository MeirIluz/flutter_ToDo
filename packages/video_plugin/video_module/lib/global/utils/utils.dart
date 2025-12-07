import 'dart:ffi';
import 'dart:io';

import 'package:video_module/global/consts/consts_string.dart';

class Utils {
  static DynamicLibrary getDynamicLibraryGst() {
    final DynamicLibrary nativeEdgeDetection = Platform.isWindows
        ? DynamicLibrary.open(ConstsString.gstreamerLaunchPlugin)
        : DynamicLibrary.process();
    return nativeEdgeDetection;
  }

  static String changeRecordingFilePath(String recordingPath) {
    DateTime now = DateTime.now();
    String formattedDateTime =
        "${now.year}-${now.month}-${now.day}_${now.hour}-${now.minute}-${now.second}";
    return recordingPath.replaceAll("{a}", formattedDateTime);
  }
}
