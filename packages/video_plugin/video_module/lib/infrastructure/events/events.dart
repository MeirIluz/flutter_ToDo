import 'package:video_module/infrastructure/interface/iimage_data.dart';

abstract class EventWithId {
  final int id;
  EventWithId(this.id);
}

class FrameReceivedEvent extends EventWithId {
  final IImageData frame;
  FrameReceivedEvent(this.frame, super.id);
}

class LostConnectionEvent extends EventWithId {
  LostConnectionEvent(super.id);
}

class VideoRecordingEvent extends EventWithId {
  final bool isRecording;
  VideoRecordingEvent(this.isRecording, super.id);
}

class WidgetSizeEvent extends EventWithId {
  final double widgetHeight;
  final double widgetWidth;
  WidgetSizeEvent(this.widgetHeight, this.widgetWidth, super.id);
}

class FrameSizeEvent extends EventWithId {
  final int imageHeight;
  final int imageWidth;
  FrameSizeEvent(this.imageHeight, this.imageWidth, super.id);
}
