part of 'video_bloc.dart';

@immutable
abstract class VideoEvent extends Equatable {
  const VideoEvent();

  @override
  List<Object> get props => [];
}

class SizeWidgetChangedEvent extends VideoEvent {
  final double widgetHeight;
  final double widgetWidth;
  const SizeWidgetChangedEvent(this.widgetHeight, this.widgetWidth);
}
