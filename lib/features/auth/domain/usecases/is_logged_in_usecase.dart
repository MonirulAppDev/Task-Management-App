import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class IsLoggedInUseCase implements UseCase<bool, NoParams> {
  final AuthRepository _repository;

  IsLoggedInUseCase(this._repository);

  @override
  Future<bool> call(NoParams params) async {
    return await _repository.isLoggedIn();
  }
}
