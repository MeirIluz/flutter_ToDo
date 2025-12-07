import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:video_module_example/infrastructure/interface/ijson_manager.dart';

class ConfigManager implements IJsonManager {
  @override
  void delete(String fileName) {}

  @override
  Map<String, dynamic> read(String fileName) {
    Map<String, dynamic> _data = {};
    try {
      var jsondata = json.decode(File(fileName).readAsStringSync())
          as Map<String, dynamic>;
      return jsondata;
    } on Exception catch (e, stack) {
      log("$e,$stack");
    }
    return _data;
  }

  @override
  void write(String fileName, Map<String, dynamic> data) {}
}
