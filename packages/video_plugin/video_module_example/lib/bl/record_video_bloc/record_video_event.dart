part of 'record__video_bloc.dart';

@immutable
abstract class RecordVideoEvent extends Equatable {
  final int id;
  RecordVideoEvent(this.id);
  @override
  List<Object> get props => [];
}

class StartRecordVideoEvent extends RecordVideoEvent {
  final int id;
  StartRecordVideoEvent(this.id) : super(0);
  @override
  List<Object> get props => [id];
}

class StopRecordVideoEvent extends RecordVideoEvent {
  final int id;
  StopRecordVideoEvent(this.id) : super(0);
  @override
  List<Object> get props => [id];
}
