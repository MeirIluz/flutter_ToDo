import 'dart:async';

import 'package:video_module/domain/models/image_data.dart';
import 'package:video_module/infrastructure/interface/ivideo_stream_data.dart';

import '../../infrastructure/events/events.dart';

class VideoStreamData implements IVideoStreamData {
  final int id;
  final String streamSource;
  final String recordingStreamSource;
  final StreamSubscription<LostConnectionEvent> lostConnectionListener;
  final StreamSubscription<VideoRecordingEvent> videoRecordingListener;
  final StreamSubscription<ImageData> imageDataListener;
  bool isPlaying;

  VideoStreamData(
      this.id,
      this.streamSource,
      this.recordingStreamSource,
      this.lostConnectionListener,
      this.videoRecordingListener,
      this.imageDataListener,
      this.isPlaying);

  @override
  void stopListeners() {
    lostConnectionListener.cancel();
    videoRecordingListener.cancel();
    imageDataListener.cancel();
  }
}
