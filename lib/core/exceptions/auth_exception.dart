class AuthException implements Exception {
  const AuthException({required this.code, required this.message});

  final String code;
  final String message;

  // ─── Named constructors for known error cases ──────────────────────────

  const AuthException.invalidCredentials()
    : code = 'invalid-credentials',
      message = 'Incorrect email or password. Please try again.';

  const AuthException.userNotFound()
    : code = 'user-not-found',
      message = 'No account found with this email address.';

  const AuthException.tooManyRequests()
    : code = 'too-many-requests',
      message = 'Too many failed attempts. Please wait a moment and try again.';

  const AuthException.networkError()
    : code = 'network-error',
      message = 'No internet connection. Check your network and try again.';

  const AuthException.unknown()
    : code = 'unknown',
      message = 'Something went wrong. Please try again.';

  @override
  String toString() => 'AuthException[$code]: $message';
}
