import 'package:event_bus/event_bus.dart';
import 'package:get_it/get_it.dart';
import 'package:video_module/infrastructure/get_it/get_it.dart';
import 'package:video_module_example/domain/models/config_manager.dart';
import 'package:video_module_example/domain/models/video_module.dart';
import 'package:video_module_example/infrastructure/interface/ijson_manager.dart';
import 'package:video_module_example/infrastructure/interface/ivideo_module.dart';

void registerVideoModelsExample() {
  GetIt.I.registerLazySingleton<IJsonManager>(() => ConfigManager());
  GetIt.I.registerLazySingleton<EventBus>(() => EventBus());
  GetIt.I.registerLazySingleton<IVideoModule>(() => VideoModule());
}

void initVideoModule() {
  initVideoModuleRepositories();
}

void registerVideoModels() {
  registerVideoModuleModels();
}
