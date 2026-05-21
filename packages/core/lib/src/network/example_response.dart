/// Just use your api response structure is OK.
/// Warning: this fromJson might has some problem
/// Recommended to use freezed generation. 
class ExampleResponse<T> {
  ///
  const ExampleResponse({
    required this.code,
    required this.message,
    this.data,
  });

  ///
  factory ExampleResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonData,
  ) {
    final code =json['code'] as int;
    final message = json['message'] as String? ?? '';
    final rawData = json['data'];

    T? parsedData;
    if (rawData == null || (rawData is String && rawData.isEmpty)) {
      parsedData = null;
    } else {
      parsedData = fromJsonData(rawData);
    }
    return ExampleResponse(
      code: code,
      message: message,
      data: parsedData,
    );
  }
  final int code;
  final String message;
  final T? data;
}