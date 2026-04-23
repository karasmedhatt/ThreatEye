abstract class AuthState {}

/// الحالة الابتدائية
class AuthInitial extends AuthState {}

/// أثناء التحميل (مثلاً وقت تسجيل الدخول)
class AuthLoading extends AuthState {}

/// المستخدم مسجل دخول
class AuthAuthenticated extends AuthState {}

/// المستخدم مش مسجل دخول
class AuthUnauthenticated extends AuthState {}

/// في حالة وجود خطأ
class AuthError extends AuthState {
  final String message;

  AuthError(this.message);
}
