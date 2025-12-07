part of 'record__video_bloc.dart';

@immutable
abstract class RecordVideoState extends Equatable {
  const RecordVideoState();

  @override
  List<Object> get props => [];
}

class RecordInitial extends RecordVideoState {}

class Recording extends RecordVideoState {
  final isRecording;

  Recording(this.isRecording);

  @override
  List<Object> get props => [isRecording];
}
