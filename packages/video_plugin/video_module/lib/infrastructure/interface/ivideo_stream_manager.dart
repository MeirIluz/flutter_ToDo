import 'dart:async';

import '../../domain/models/image_data.dart';

abstract class IVideoStreamManager {
  void launchConnection(String streamSource);
  void closeConnection();
  void restartConnection();
  Stream<ImageData> get dataStream;
}
