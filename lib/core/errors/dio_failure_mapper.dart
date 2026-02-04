import 'package:dio/dio.dart';
import 'package:programacion_funcional/core/errors/failure.dart';

Failure mapDioError(DioException e) {
  final status = e.response?.statusCode;
  final path = e.requestOptions.path;

  if (e.response == null) {
    return NetworkFailure(
      'NETWORK',
      'No hay conexión o el servicio no responde.',
      meta: {'type': e.type.name, 'path': path},
    );
  }

  if (status == 404) {
    return NotFoundFailure(
      'NOT_FOUND',
      'Pokémon no encontrado.',
      meta: {'statusCode': status, 'path': path},
    );
  }

  if (status != null && status >= 500) {
    return ServerFailure(
      'SERVER',
      'Error del servidor.',
      meta: {'statusCode': status, 'path': path},
    );
  }

  return NetworkFailure(
    'HTTP',
    'Error HTTP.',
    meta: {'statusCode': status, 'path': path, 'body': e.response?.data},
  );
}
