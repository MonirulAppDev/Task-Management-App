import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import '../models/user_dto.dart';

part 'auth_api_client.g.dart';

@RestApi()
@lazySingleton
abstract class AuthApiClient {
  @factoryMethod
  factory AuthApiClient(Dio dio) = _AuthApiClient;

  @POST('/auth/login')
  Future<UserDto> login(@Body() Map<String, dynamic> body);
}
