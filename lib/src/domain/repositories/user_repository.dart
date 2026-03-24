import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';

abstract interface class UserRepository {
  Future<Either<Failure, User>> getUserById(String id);
}
