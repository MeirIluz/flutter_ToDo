import 'package:flutter/material.dart';

import 'package:video_module_example/infrastructure/get_it/get_it.dart';
import 'package:video_module_example/view/pages/main_page.dart';

void main() {
  registerVideoModelsExample();

  registerVideoModels();
  initVideoModule();

  runApp(const MainPage());
}
