import 'package:flutter/foundation.dart';
import 'package:video_module/infrastructure/interface/iimage_data.dart';

class ImageData implements IImageData {
  late int width;
  late int height;
  late Uint8List buffer;

  ImageData(this.width, this.height, this.buffer);
}
