abstract class ApiConsumer {
  Future get(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParametiers,
    bool isFormData = false,
  });
}
