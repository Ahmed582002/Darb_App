import 'package:supabase_flutter/supabase_flutter.dart';

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error occurred.']);

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection.']);

  @override
  String toString() => message;
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache error occurred.']);

  @override
  String toString() => message;
}

// Handles Supabase auth errors (login, register, OTP, password reset …)
Never handleAuthException(AuthException e) {
  final code = int.tryParse(e.statusCode ?? '');
  switch (code) {
    case 400:
      throw ServerException(e.message);
    case 401:
      throw ServerException(e.message);
    case 403:
      throw ServerException(e.message);
    case 404:
      throw ServerException(e.message);
    case 422:
      throw ServerException(e.message);
    case 429:
      throw ServerException('Too many requests. Please try again later.');
    default:
      throw ServerException(e.message);
  }
}

// Handles Supabase database errors (PostgREST / PostgreSQL)
Never handlePostgrestException(PostgrestException e) {
  switch (e.code) {
    case '23505': // unique_violation
      throw ServerException('This record already exists.');
    case '23503': // foreign_key_violation
      throw ServerException('Related record not found.');
    case '42501': // insufficient_privilege
      throw ServerException('You do not have permission to perform this action.');
    case 'PGRST116': // .single() returned no rows
      throw ServerException('Record not found.');
    default:
      throw ServerException(e.message);
  }
}
