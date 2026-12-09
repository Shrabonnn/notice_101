class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  static const noInternetMessage = 'No internet connection.';

  final String message;
  final int? statusCode;

  bool get isNoInternet => message == noInternetMessage;

  @override
  String toString() => message;
}
