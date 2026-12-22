import '../../../core/usecase/usecase.dart';
import '../repository/auth.dart';

class isLoggedInUseCase extends UseCase<bool, dynamic> {
  final AuthRepository repository;

  isLoggedInUseCase(this.repository);

  @override
  Future<bool> call({params}) async {
    return repository.isLoggedIn();
  }
}
