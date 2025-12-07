abstract class IVideoRepository {
  void playVideo(String? streamSource, String? recordingStreamSource, int id);
  void stopVideo(int id);
  void resumeVideo(int id);
  void close();
}
