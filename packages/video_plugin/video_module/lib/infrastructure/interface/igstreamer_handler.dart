import '../../domain/models/gstreamer_element.dart';

abstract class IGstreamerHandler {
  GstElement init(String streamSource);
  void close();
}
