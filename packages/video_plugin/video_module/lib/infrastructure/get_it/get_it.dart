import 'package:get_it/get_it.dart';
import 'package:video_module/domain/models/gstreamer_handler.dart';
import 'package:video_module/domain/models/gstreamer_manager.dart';
import 'package:video_module/domain/repository/video_repository.dart';
import 'package:video_module/infrastructure/interface/igstreamer_handler.dart';
import 'package:video_module/infrastructure/interface/ivideo_repository.dart';
import 'package:video_module/infrastructure/interface/ivideo_stream_manager.dart';

void initVideoModuleRepositories() {
  GetIt.I.registerSingleton<IVideoRepository>(VideoRepository());
}

void registerVideoModuleModels() {
  GetIt.I.registerFactoryParam<IVideoStreamManager, int, void>(
      (param1, param2) => GstreamerManager(param1));
  GetIt.I.registerFactory<IGstreamerHandler>(() => GstreamerHandler());
}
