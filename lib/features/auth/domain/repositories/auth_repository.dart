import 'package:aplicacion_upea_2/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
}
