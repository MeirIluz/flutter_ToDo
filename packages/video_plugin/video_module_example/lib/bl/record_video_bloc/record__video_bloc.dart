import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:event_bus/event_bus.dart';
import 'package:get_it/get_it.dart';
import 'package:video_module/infrastructure/events/events.dart';
import 'package:meta/meta.dart';

part 'record_video_event.dart';
part 'record_video_state.dart';

class RecordVideoBloc extends Bloc<RecordVideoEvent, RecordVideoState> {
  final EventBus _eventBus;
  late bool _isRecording;
  late StreamSubscription<FrameReceivedEvent> _frameReceivedListener;
  late StreamSubscription<LostConnectionEvent> _lostConnectionListener;

  RecordVideoBloc()
      : _eventBus = GetIt.I.get(),
        _isRecording = false,
        super(Recording(false)) {
    _registerEventListener();
    on<StartRecordVideoEvent>(_onStart);
    on<StopRecordVideoEvent>(_onStop);
  }

  Future<void> _registerEventListener() async {
    _frameReceivedListener = _eventBus.on<FrameReceivedEvent>().listen((event) {
      emit(Recording(_isRecording));
    });
    _lostConnectionListener =
        _eventBus.on<LostConnectionEvent>().listen((event) {
      emit(RecordInitial());
    });
  }

  void _onStart(RecordVideoEvent event, Emitter<RecordVideoState> emit) {
    _eventBus.fire(VideoRecordingEvent(true, event.id));
    _isRecording = true;
    emit(Recording(_isRecording));
  }

  void _onStop(RecordVideoEvent event, Emitter<RecordVideoState> emit) {
    _eventBus.fire(VideoRecordingEvent(false, event.id));
    _isRecording = false;
    emit(Recording(_isRecording));
  }

  @override
  Future<void> close() {
    _frameReceivedListener.cancel();
    _lostConnectionListener.cancel();
    return super.close();
  }
}
