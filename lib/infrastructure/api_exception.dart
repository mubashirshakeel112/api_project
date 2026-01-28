class ApiException implements Exception{
  int statusCode;
  String message;
  String methodName;

  ApiException(this.methodName, this.statusCode, this.message);

  @override
  String toString(){
    return '$methodName - Status Code: $statusCode - Response: $message';
  }
}