class DataNotFoundException implements Exception {
  final String errorMessage;

  DataNotFoundException([
    this.errorMessage = 'Requested data not found',
  ]);
}
