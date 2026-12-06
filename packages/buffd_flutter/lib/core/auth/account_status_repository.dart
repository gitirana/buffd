import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_status_repository.g.dart';

abstract interface class AccountStatusRepository {
  Future<bool> hasPendingTerms();

  Future<bool> hasProfile();
}

@Riverpod(keepAlive: true)
AccountStatusRepository accountStatusRepository(Ref ref) =>
    throw UnimplementedError(
      'Override accountStatusRepositoryProvider until legal.pending and '
      'profile.mine exist.',
    );
