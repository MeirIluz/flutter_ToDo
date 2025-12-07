import 'package:bloc/bloc.dart';
import 'package:event_bus/event_bus.dart';
import 'package:get_it/get_it.dart';
import 'package:meta/meta.dart';

import 'package:video_module_example/infrastructure/interface/ivideo_module.dart';
import 'package:equatable/equatable.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final IVideoModule _iVideoMudole;

  MainBloc()
      : _iVideoMudole = GetIt.I.get(),
        super(MainInitial()) {
    on<PlayStreamEvent>(_onPlayStream);
    on<StopStreamEvent>(_onStopStream);
    on<ResumeStreamEvent>(_onResumeStream);
  }

  void _onPlayStream(MainEvent event, Emitter<MainState> emit) {
    _iVideoMudole.play(event.id);
  }

  void _onStopStream(MainEvent event, Emitter<MainState> emit) {
    _iVideoMudole.stop(event.id);
  }

  void _onResumeStream(MainEvent event, Emitter<MainState> emit) {
    _iVideoMudole.resume(event.id);
  }
}
