import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../repository/auth.dart';

class SendPasswordResetEmailCase extends UseCase<Either, String> {
  final AuthRepository repository;

  SendPasswordResetEmailCase(this.repository);

  @override
  Future<Either<String, void>> call({String? params}) async {
    return await repository.sendPasswordResetEmail(params!);
  }
}
