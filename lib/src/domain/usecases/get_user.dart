import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUser implements UseCase<User, GetUserParams> {
  final UserRepository _repository;
  const GetUser(this._repository);

  @override
  Future<Either<Failure, User>> call(GetUserParams params) =>
      _repository.getUserById(params.id);
}

class GetUserParams extends Equatable {
  final String id;
  const GetUserParams(this.id);
  @override
  List<Object> get props => [id];
}
