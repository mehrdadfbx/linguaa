// lib/cubit/auth_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/google_auth_service.dart';

// State‌های مختلف
abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final String apiToken;
  Authenticated(this.apiToken);
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

// Cubit
class AuthCubit extends Cubit<AuthState> {
  final GoogleAuthService _authService = GoogleAuthService();
  static const String _tokenKey = 'api_token';

  AuthCubit() : super(AuthInitial()) {
    checkPreviousLogin(); // بررسی توکن ذخیره شده در استارت
  }

  // بارگذاری توکن از حافظه
  Future<void> checkPreviousLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString(_tokenKey);
    if (savedToken != null && savedToken.isNotEmpty) {
      emit(Authenticated(savedToken));
    } else {
      emit(Unauthenticated());
    }
  }

  // ورود با گوگل
  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    try {
      final token = await _authService.signInAndGetApiToken();
      if (token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_tokenKey, token);
        emit(Authenticated(token));
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  // خروج
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    emit(Unauthenticated());
    // همچنین می‌توانید از GoogleSignIn().signOut() هم استفاده کنید
  }
}
