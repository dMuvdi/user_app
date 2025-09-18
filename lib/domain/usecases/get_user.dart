import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUser {
  const GetUser(this._repository);

  final UserRepository _repository;

  Future<User?> call() async {
    return await _repository.getUser();
  }
}
