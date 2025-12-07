import 'dart:ffi';

class GstElement {
  Pointer<Void> nativePtr;
  GstElement({required this.nativePtr});
}
