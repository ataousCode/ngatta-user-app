import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';

class AuthService {
  final Dio _dio;

  AuthService(this._dio);

  Future<bool> requestOtp(String phoneNumber) async {
    try {
      final response = await _dio.post('/auth/request-otp', data: {
        'phone': phoneNumber,
      });
      return response.statusCode == 201 || response.statusCode == 200;
    } on DioException catch (e) {
      debugPrint('[AUTH] requestOtp error: ${e.response?.statusCode} ${e.response?.data}');
      return false;
    } catch (e) {
      debugPrint('[AUTH] requestOtp unexpected error: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>?> verifyOtp(String phoneNumber, String code) async {
    try {
      final response = await _dio.post('/auth/verify-otp', data: {
        'phone': phoneNumber,
        'code': code, // Backend VerifyOtpDto expects 'code', not 'otp'
      });
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        return response.data;
      }
      return null;
    } on DioException catch (e) {
      debugPrint('[AUTH] verifyOtp error: ${e.response?.statusCode} ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('[AUTH] verifyOtp unexpected error: $e');
      return null;
    }
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  final dio = ref.watch(apiClientProvider);
  return AuthService(dio);
});
