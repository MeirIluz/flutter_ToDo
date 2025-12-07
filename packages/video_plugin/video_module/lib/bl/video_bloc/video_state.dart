part of 'video_bloc.dart';

abstract class VideoState extends Equatable {
  @override
  List<Object> get props => [];
}

class VideoStateInitial extends VideoState {}

class VideoStateUpdateFrame extends VideoState {
  final ui.Image image;
  final bool isConnected;

  VideoStateUpdateFrame({required this.image, required this.isConnected});

  @override
  List<Object> get props => [image, isConnected];
}

class VideoStateConnectionLost extends VideoState {}
