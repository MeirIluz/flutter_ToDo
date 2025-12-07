class ConstsString {
  static const String version = "v1.0.0";

//! Gstreamer Manager
  static const String nativeGstPullSampleFunction = "native_gst_pull_sample";
  static const String nativeGstSampleWidthFunction = "native_gst_sample_width";
  static const String nativeGstSampleHeightFunction =
      "native_gst_sample_height";
  static const String nativeGstSampleBufferFunction =
      "native_gst_sample_buffer";
  static const String nativeGstSampleFormatFunction =
      "native_gst_sample_format";
  static const String nativeGstSampleReleaseFunction =
      "native_gst_sample_release";

//! Gstreamer Handler
  static const String appSinkName = "appsink";
  static const String nativeGstParseLaunchFunction = "native_gst_parse_launch";
  static const String nativeGstElementSetStateFunction =
      "native_gst_element_set_state";
  static const String nativeGstGetAppSinkByNameFunction =
      "native_gst_get_app_sink_by_name";

//! Utils
  static const String gstreamerLaunchPlugin = "gstreamer_launch_plugin.dll";
}
