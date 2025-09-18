import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_data_source.dart';
import '../models/user_model.dart';

class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({
    required this.localDataSource,
    required this.networkInfo,
  });

  final UserLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  @override
  Future<void> saveUser(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      await localDataSource.saveUser(userModel);
    } on CacheException catch (e) {
      throw CacheFailure(message: e.message);
    }
  }

  @override
  Future<User?> getUser() async {
    try {
      final userModel = await localDataSource.getUser();
      return userModel;
    } on CacheException catch (e) {
      throw CacheFailure(message: e.message);
    }
  }

  @override
  Future<void> deleteUser() async {
    try {
      await localDataSource.deleteUser();
    } on CacheException catch (e) {
      throw CacheFailure(message: e.message);
    }
  }
}
