import 'package:easy_localization/easy_localization.dart';

import '../generated/locale_keys.g.dart';

enum ApiErrorType {
  timeout,
  noInternet,
  serverError,
  formatError,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  validationError,
  internalServerError,
  badRequest,
  canceled,
  payloadTooLarge,
  unsupportedMediaType,
  tooManyRequests,
  badGateway,
  serviceUnavailable,
  gatewayTimeout,
  unknown,
}
extension ApiErrorTypeMessage on ApiErrorType {
  String get message {
    switch (this) {
      case ApiErrorType.timeout:
        return LocaleKeys.timeout.tr();
      case ApiErrorType.noInternet:
        return LocaleKeys.noInternet.tr();
      case ApiErrorType.serverError:
        return LocaleKeys.serverError.tr();
      case ApiErrorType.formatError:
        return LocaleKeys.formatError.tr();
      case ApiErrorType.unauthorized:
        return LocaleKeys.unauthorized.tr();
      case ApiErrorType.forbidden:
        return LocaleKeys.forbidden.tr();
      case ApiErrorType.notFound:
        return LocaleKeys.notFound.tr();
      case ApiErrorType.conflict:
        return LocaleKeys.conflict.tr();
      case ApiErrorType.validationError:
        return LocaleKeys.validationError.tr();
      case ApiErrorType.internalServerError:
        return LocaleKeys.internalServerError.tr();
      case ApiErrorType.badRequest:
        return LocaleKeys.badRequest.tr();
      case ApiErrorType.canceled:
        return LocaleKeys.canceled.tr();
      case ApiErrorType.payloadTooLarge:
        return LocaleKeys.payloadTooLarge.tr() ;
      case ApiErrorType.unsupportedMediaType:
        return LocaleKeys.unsupportedMediaType.tr() ;
      case ApiErrorType.tooManyRequests:
        return LocaleKeys.tooManyRequests.tr() ;
      case ApiErrorType.badGateway:
        return LocaleKeys.badGateway.tr();
      case ApiErrorType.serviceUnavailable:
        return LocaleKeys.serviceUnavailable.tr() ;
      case ApiErrorType.gatewayTimeout:
        return LocaleKeys.gatewayTimeout.tr() ;
      case ApiErrorType.unknown:
        return LocaleKeys.unknown.tr();
    }
  }
}

