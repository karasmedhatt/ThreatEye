/// API-related constants.
/// Populated when the backend is ready.
class ApiConstants {
  ApiConstants._();

  // Base URL — replace with actual backend URL when available
  static const String baseUrl = 'https://api.threatpulse.io/v1';

  // Connection timeouts (milliseconds)
  static const int connectTimeoutMs = 15000;
  static const int receiveTimeoutMs = 15000;
  static const int sendTimeoutMs = 15000;

  // Auth header key
  static const String authHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer';
  static const String contentTypeJson = 'application/json';

  // API version
  static const String apiVersion = 'v1';
}