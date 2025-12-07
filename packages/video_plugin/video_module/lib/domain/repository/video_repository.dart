import 'dart:async';

import 'package:event_bus/event_bus.dart';
import 'package:get_it/get_it.dart';
import 'package:video_module/domain/models/video_stream_data.dart';

import 'package:video_module/global/utils/utils.dart';
import 'package:video_module/infrastructure/events/events.dart';
import 'package:video_module/infrastructure/exceptions/exceptions.dart';

import 'package:video_module/infrastructure/interface/ivideo_stream_manager.dart';
import 'package:video_module/infrastructure/interface/ivideo_repository.dart';

import 'package:video_module/domain/models/image_data.dart';

import '../../infrastructure/interface/ivideo_stream_data.dart';

class VideoRepository implements IVideoRepository {
  final EventBus _eventBus;
  final List<IVideoStreamManager> _ivideoStreamManagerList = [];
  final List<IVideoStreamData> _ivideoStreamDataList = [];

  VideoRepository() : _eventBus = GetIt.I.get();

  @override
  void playVideo(String? streamSource, String? recordingStreamSource, int id) {
    var isNewId = (id == _ivideoStreamManagerList.length);
    if (streamSource != null && recordingStreamSource != null) {
      if (isNewId) {
        _ivideoStreamManagerList.add(GetIt.I.get(param1: id));
        _ivideoStreamDataList.add(
            _generateVideoStreamData(id, streamSource, recordingStreamSource));
        _launchConnection(id);
      }
    } else {
      throw InvalidArgumentsVideoException();
    }
  }

  @override
  void stopVideo(int id) {
    if (id < 0 || id >= _ivideoStreamManagerList.length) return;
    var videoStreamData = _ivideoStreamDataList[id] as VideoStreamData;
    if (videoStreamData.isPlaying) {
      _ivideoStreamManagerList[id].closeConnection();
      _ivideoStreamDataList[id].stopListeners();
      videoStreamData.isPlaying = false;
    }
  }

  @override
  void resumeVideo(int id) {
    if (id < 0 || id >= _ivideoStreamManagerList.length) return;
    var videoStreamData = _ivideoStreamDataList[id] as VideoStreamData;
    if (!videoStreamData.isPlaying) {
      _ivideoStreamDataList[id] = _generateVideoStreamData(id,
          videoStreamData.streamSource, videoStreamData.recordingStreamSource);
      _launchConnection(id);
      videoStreamData.isPlaying = true;
    }
  }

  @override
  void close() {
    for (var videoStreamData in _ivideoStreamDataList) {
      videoStreamData.stopListeners();
    }
    for (var videoStreamManager in _ivideoStreamManagerList) {
      videoStreamManager.closeConnection();
    }
    _ivideoStreamManagerList.clear();
    _ivideoStreamDataList.clear();
  }

  void _launchConnection(int id) {
    _ivideoStreamManagerList[id].launchConnection(
        (_ivideoStreamDataList[id] as VideoStreamData).streamSource);
  }

  VideoStreamData _generateVideoStreamData(
      int id, String streamSource, String recordingStreamSource) {
    var imageDataListener = _ivideoStreamManagerList[id]
        .dataStream
        .listen((ImageData dataReceived) {
      _eventBus.fire(FrameReceivedEvent(dataReceived, id));
    });
    var lostConnectionListener =
        _eventBus.on<LostConnectionEvent>().listen((event) {
      if (event.id != id) return;
      _ivideoStreamManagerList[id].restartConnection();
    });
    var videoRecordingListener =
        _eventBus.on<VideoRecordingEvent>().listen((event) {
      if (event.id != id) return;
      _ivideoStreamManagerList[id].closeConnection();
      late String _currentRecordingStreamSource;
      if (event.isRecording) {
        _currentRecordingStreamSource =
            Utils.changeRecordingFilePath(recordingStreamSource);
      }
      _ivideoStreamManagerList[id].launchConnection(
          event.isRecording ? _currentRecordingStreamSource : streamSource);
    });

    return VideoStreamData(
        id,
        streamSource,
        recordingStreamSource,
        lostConnectionListener,
        videoRecordingListener,
        imageDataListener,
        true);
  }
}
