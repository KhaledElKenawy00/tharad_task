import 'package:api_test/core/errors/error_model.dart';
import 'package:dio/dio.dart';

// 1. الكلاسات بتاعتك زي ما هي
//==================================
//!ServerException
class ServerException implements Exception {
  final ErrorModel errorModel;
  ServerException(this.errorModel);
}

//!CacheExeption
class CacheExeption implements Exception {
  final String errorMessage;
  CacheExeption({required this.errorMessage});
}

class BadCertificateException extends ServerException {
  BadCertificateException(super.errorModel);
}

class ConnectionTimeoutException extends ServerException {
  ConnectionTimeoutException(super.errorModel);
}

class BadResponseException extends ServerException {
  BadResponseException(super.errorModel);
}

class ReceiveTimeoutException extends ServerException {
  ReceiveTimeoutException(super.errorModel);
}

class ConnectionErrorException extends ServerException {
  ConnectionErrorException(super.errorModel);
}

class SendTimeoutException extends ServerException {
  SendTimeoutException(super.errorModel);
}

class UnauthorizedException extends ServerException {
  UnauthorizedException(super.errorModel);
}

class ForbiddenException extends ServerException {
  ForbiddenException(super.errorModel);
}

class NotFoundException extends ServerException {
  NotFoundException(super.errorModel);
}

class CofficientException extends ServerException {
  CofficientException(super.errorModel);
}

class CancelException extends ServerException {
  CancelException(super.errorModel);
}

class UnknownException extends ServerException {
  UnknownException(super.errorModel);
}

// 2. تعديل دالة handleDioException (أصبحت آمنة)
//===========================================
handleDioException(DioException e) {
  late ErrorModel errorModel;

  switch (e.type) {
    //
    // ===== حالات لا يوجد فيها e.response (لا تقرأ e.response!.data) =====
    //
    case DioExceptionType.connectionError:
      errorModel = ErrorModel(
        message: "خطأ في الاتصال، تحقق من شبكة الإنترنت.",
        status: "fail",
      );
      throw ConnectionErrorException(errorModel);

    case DioExceptionType.badCertificate:
      errorModel = ErrorModel(message: "Bad certificate.", status: "fail");
      throw BadCertificateException(errorModel);

    case DioExceptionType.connectionTimeout:
      errorModel = ErrorModel(message: "انتهى وقت الاتصال.", status: "fail");
      throw ConnectionTimeoutException(errorModel);

    case DioExceptionType.receiveTimeout:
      errorModel = ErrorModel(
        message: "انتهى وقت استقبال البيانات.",
        status: "fail",
      );
      throw ReceiveTimeoutException(errorModel);

    case DioExceptionType.sendTimeout:
      errorModel = ErrorModel(
        message: "انتهى وقت إرسال البيانات.",
        status: "fail",
      );
      throw SendTimeoutException(errorModel);

    case DioExceptionType.cancel:
      errorModel = ErrorModel(message: "تم إلغاء الطلب.", status: "fail");
      throw CancelException(errorModel);

    case DioExceptionType.unknown:
      errorModel = ErrorModel(
        message: "خطأ غير معروف: ${e.message}",
        status: "fail",
      );
      throw UnknownException(errorModel);

    //
    // ===== حالات يوجد فيها e.response (يمكن قراءة e.response.data) =====
    //
    case DioExceptionType.badResponse:
      // هنا (وفقط هنا) نقدر نقرأ e.response.data
      try {
        // 1. نحاول نقرأ الـ ErrorModel من الـ JSON اللي راجع
        errorModel = ErrorModel.fromJson(e.response!.data);
      } catch (ex) {
        // 2. لو فشلنا (مثلاً رجع HTML أو نص عادي مش JSON)
        // بنعمل ErrorModel يدوي
        errorModel = ErrorModel(
          message: e.response?.statusMessage ?? "Bad Response",
          status: e.response?.statusCode?.toString() ?? "fail",
          data: e.response?.data,
        );
      }

      // 3. بنرمي الـ Exception المخصص بناءً على الـ StatusCode
      switch (e.response?.statusCode) {
        case 400: // Bad request
          throw BadResponseException(errorModel);
        case 401: //unauthorized
          throw UnauthorizedException(errorModel);
        case 403: //forbidden
          throw ForbiddenException(errorModel);
        case 404: //not found
          throw NotFoundException(errorModel);
        case 409: //cofficient
          throw CofficientException(errorModel);
        case 500:
        case 504: // (e.g. Gateway Timeout)
        default:
          throw ServerException(errorModel); // ارمي الـ Exception الأساسي
      }
  }
}
