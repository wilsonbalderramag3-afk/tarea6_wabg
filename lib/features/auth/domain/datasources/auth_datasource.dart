import 'package:aplicacion_upea_2/features/auth/domain/entities/user_entity.dart';

abstract class AuthDatasource {
  Future<User> login(String email, String password);
}
