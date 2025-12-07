import 'dart:async';
import 'dart:typed_data';

import 'dart:ui' as ui;
import 'package:get_it/get_it.dart';
import 'package:video_module/global/consts/consts.dart';

import 'package:bloc/bloc.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:video_module/domain/models/image_data.dart';
import 'package:video_module/infrastructure/events/events.dart';
import 'package:video_module/infrastructure/interface/iimage_data.dart';

import 'package:equatable/equatable.dart';

part 'video_event.dart';
part 'video_state.dart';

class VideoBloc extends Bloc<VideoEvent, VideoState> {
  final EventBus _eventBus;
  final int _id;
  late int _originalImageWidth;
  late int _originalImageheight;
  late StreamSubscription<FrameReceivedEvent> _frameReceivedListener;
  late StreamSubscription<LostConnectionEvent> _lostConnectionListener;
  double _currentHeight = Consts.defaultImageHeight.toDouble();
  double _currentWidth = Consts.defaultImageWidth.toDouble();
  ui.Image? _currentImage;

  VideoBloc(this._id)
      : _eventBus = GetIt.I.get(),
        super(VideoStateInitial()) {
    _registerEventListener();
  }

  @override
  Future<void> close() {
    _frameReceivedListener.cancel();
    _lostConnectionListener.cancel();
    return super.close();
  }

  void _registerEventListener() {
    _frameReceivedListener = _eventBus.on<FrameReceivedEvent>().listen((event) {
      if (event.id != _id) return;
      _decodeImage(event.frame);
    });
    _lostConnectionListener =
        _eventBus.on<LostConnectionEvent>().listen((event) {
      if (event.id != _id) return;
      if (_currentImage == null) {
        emit(VideoStateConnectionLost());
      } else {
        emit(VideoStateUpdateFrame(image: _currentImage!, isConnected: false));
      }
    });

    on<SizeWidgetChangedEvent>(
      (event, emit) {
        _eventBus
            .fire(WidgetSizeEvent(event.widgetHeight, event.widgetWidth, _id));
        _onSizeWigetChanged(event, emit);
      },
    );
  }

  void _onSizeWigetChanged(
      SizeWidgetChangedEvent event, Emitter<VideoState> emit) {
    _currentHeight = event.widgetHeight;
    _currentWidth = event.widgetWidth;
  }

  void _decodeImage(IImageData _imageData) {
    _imageData = _imageData as ImageData;
    _originalImageWidth = _imageData.width;
    _originalImageheight = _imageData.height;
    _eventBus
        .fire(FrameSizeEvent(_originalImageheight, _originalImageWidth, _id));

    ui.decodeImageFromPixels(_imageData.buffer, _imageData.width,
        _imageData.height, ui.PixelFormat.rgba8888, _decodeImageCallBack,
        targetHeight: _currentHeight.toInt(),
        targetWidth: _currentWidth.toInt());
  }

  void _decodeImageCallBack(ui.Image image) {
    _currentImage = image;
    emit(VideoStateUpdateFrame(image: image, isConnected: true));
  }
}
