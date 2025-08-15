class PaginatedResult<T> {
  final List<T> items;
  final int totalCount;
  final int page;
  final int pageSize;

  PaginatedResult({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
  });
}

enum BookingFilter {
  upcoming,
  past,
  cancelled,
  all,
}

class AdminServiceException implements Exception {
  final String message;
  final dynamic error;
  final StackTrace stackTrace;

  AdminServiceException({
    required this.message,
    required this.error,
    required this.stackTrace,
  });

  @override
  String toString() => 'AdminServiceException: $message\n$error';
}