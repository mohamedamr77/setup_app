import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../utils/enum/api_error_type.dart';


/// Base Failure class
abstract class Failure extends Equatable {
  final String errorMessage;
  final ApiErrorType errorType;

  const Failure({required this.errorMessage, required this.errorType});

  @override
  List<Object> get props => [errorMessage, errorType];
}

/// Server Failure Implementation
class ServerFailure extends Failure {
  const ServerFailure({
    required super.errorMessage,
    required super.errorType,
  });

  /// Create ServerFailure from DioException
  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ServerFailure(
          errorMessage: ApiErrorType.timeout.message,
          errorType: ApiErrorType.timeout,
        );
      case DioExceptionType.badCertificate:
        return ServerFailure(
          errorMessage: ApiErrorType.serverError.message,
          errorType: ApiErrorType.serverError,
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response?.data,
          dioException.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return ServerFailure(
          errorMessage: ApiErrorType.canceled.message,
          errorType: ApiErrorType.canceled,
        );
      case DioExceptionType.connectionError:
        return ServerFailure(
          errorMessage: ApiErrorType.noInternet.message,
          errorType: ApiErrorType.noInternet,
        );
      case DioExceptionType.unknown:

        return ServerFailure(
          errorMessage: ApiErrorType.unknown.message,
          errorType: ApiErrorType.unknown,
        );
    }
  }

  /// Handle status codes
  factory ServerFailure.fromResponse(dynamic response, int? statusCode) {
    final errorMessage = _extractErrorMessage(response);

    if (statusCode == null) {
      return ServerFailure(
        errorMessage: errorMessage ?? "Unexpected error. No status code.",
        errorType: ApiErrorType.unknown,
      );
    }

    switch (statusCode) {
      case 400:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.badRequest.message,
          errorType: ApiErrorType.badRequest,
        );
      case 401:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.unauthorized.message,
          errorType: ApiErrorType.unauthorized,
        );
      case 403:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.forbidden.message,
          errorType: ApiErrorType.forbidden,
        );
      case 404:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.notFound.message,
          errorType: ApiErrorType.notFound,
        );
      case 409:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.conflict.message,
          errorType: ApiErrorType.conflict,
        );
      case 413:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.payloadTooLarge.message,
          errorType: ApiErrorType.payloadTooLarge,
        );
      case 415:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.unsupportedMediaType.message,
          errorType: ApiErrorType.unsupportedMediaType,
        );
      case 429:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.tooManyRequests.message,
          errorType: ApiErrorType.tooManyRequests,
        );
      case 500:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.internalServerError.message,
          errorType: ApiErrorType.internalServerError,
        );
      case 502:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.badGateway.message,
          errorType: ApiErrorType.badGateway,
        );
      case 503:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.serviceUnavailable.message,
          errorType: ApiErrorType.serviceUnavailable,
        );
      case 504:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.gatewayTimeout.message,
          errorType: ApiErrorType.gatewayTimeout,
        );
      default:
        return ServerFailure(
          errorMessage: errorMessage ?? ApiErrorType.unknown.message,
          errorType: ApiErrorType.unknown,
        );
    }
  }

  /// Extract error message from API response if available
  static String? _extractErrorMessage(dynamic response) {
    if (response is Map<String, dynamic>) {
      if (response.containsKey('error')) {
        final error = response['error'];
        if (error is Map<String, dynamic> && error.containsKey('message')) {
          return error['message']?.toString();
        }
        return error.toString();
      } else if (response.containsKey('message')) {
        return response['message']?.toString();
      }
    }
    return null; // fallback to enum default
  }
}
