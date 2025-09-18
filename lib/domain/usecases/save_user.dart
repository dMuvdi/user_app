import '../entities/user.dart';
import '../repositories/user_repository.dart';

class SaveUser {
  const SaveUser(this._repository);

  final UserRepository _repository;

  Future<void> call(User user) async {
    return await _repository.saveUser(user);
  }
}
