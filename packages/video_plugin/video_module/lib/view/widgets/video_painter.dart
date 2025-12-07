import 'package:flutter/widgets.dart';
import 'dart:ui' as ui;

class VideoPainter extends CustomPainter {
  final ui.Image _image;
  late bool _repaint;

  VideoPainter(this._image) {
    _repaint = true;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawImage(_image, const Offset(0.0, 0.0), Paint());
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return _repaint;
  }
}
