import 'package:buffd_flutter/core/auth/account_status_repository.dart';
import 'package:buffd_flutter/core/auth/auth_session_manager_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_state.g.dart';

enum AuthStatus { signedOut, termsPending, profileMissing, ready }

@Riverpod(keepAlive: true)
class AuthState extends _$AuthState {
  @override
  Future<AuthStatus> build() async {
    final manager = ref.watch(authSessionManagerProvider);
    await ref.watch(sessionRestoredProvider.future);
    _invalidateOnSessionChange(manager.authInfoListenable);
    if (!manager.isAuthenticated) return AuthStatus.signedOut;
    return _statusOf(ref.read(accountStatusRepositoryProvider));
  }

  void _invalidateOnSessionChange(Listenable session) {
    session.addListener(ref.invalidateSelf);
    ref.onDispose(() => session.removeListener(ref.invalidateSelf));
  }

  Future<AuthStatus> _statusOf(AccountStatusRepository account) async {
    if (await account.hasPendingTerms()) return AuthStatus.termsPending;
    if (!await account.hasProfile()) return AuthStatus.profileMissing;
    return AuthStatus.ready;
  }
}
