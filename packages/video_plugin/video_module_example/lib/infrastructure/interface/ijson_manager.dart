abstract class IJsonManager {
  Map<String, dynamic> read(String fileName);
  void write(String fileName, Map<String, dynamic> data);
  void delete(String fileName);
}
