part of 'main_bloc.dart';

@immutable
abstract class MainEvent extends Equatable {
  final int id;
  MainEvent(this.id);
  @override
  List<Object> get props => [];
}

class PlayStreamEvent extends MainEvent {
  final int id;
  PlayStreamEvent(this.id) : super(0);
  @override
  List<Object> get props => [id];
}

class StopStreamEvent extends MainEvent {
  final int id;
  StopStreamEvent(this.id) : super(0);
  @override
  List<Object> get props => [id];
}

class ResumeStreamEvent extends MainEvent {
  final int id;
  ResumeStreamEvent(this.id) : super(0);
  @override
  List<Object> get props => [id];
}
