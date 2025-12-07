import 'package:get_it/get_it.dart';
import 'package:video_module/infrastructure/interface/ivideo_repository.dart';
import 'package:video_module_example/global/consts/consts_string.dart';
import 'package:video_module_example/global/enums/enums.dart';
import 'package:video_module_example/infrastructure/interface/ijson_manager.dart';
import 'package:video_module_example/infrastructure/interface/ivideo_module.dart';

class VideoModule implements IVideoModule {
  final IJsonManager _configManager;
  final IVideoRepository _iVideoRepository;

  late String _primaryStreamSource;
  late String _secondaryStreamSource;
  late String _primaryRecordingStreamSource;
  late String _secondaryRecordingStreamSource;

  VideoModule()
      : _configManager = GetIt.I.get(),
        _iVideoRepository = GetIt.I.get() {
    var _configData = _configManager.read(ConstsString.configFileName);
    _primaryStreamSource =
        _configData[ConstsString.configKeykarnafColibriStreamSource];
    _secondaryStreamSource =
        _configData[ConstsString.configKeykarnafStreamSource];
    _primaryRecordingStreamSource =
        _configData[ConstsString.configKeykarnafColibriRecordingStreamSource];
    _secondaryRecordingStreamSource =
        _configData[ConstsString.configKeykarnafRecordingStreamSource];
  }

  void play(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.playVideo(_primaryStreamSource,
          _primaryRecordingStreamSource, VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.playVideo(_secondaryStreamSource,
          _secondaryRecordingStreamSource, VideoSource.secondary.value);
    }
  }

  void stop(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.stopVideo(VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.stopVideo(VideoSource.secondary.value);
    }
  }

  void resume(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.resumeVideo(VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.resumeVideo(VideoSource.secondary.value);
    }
  }
}
