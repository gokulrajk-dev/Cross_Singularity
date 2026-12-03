import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:singularity/feature/auth/domain/repositories/login_repo.dart';
import 'package:singularity/shared/storage/token_Storage.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class Auth_Cubit extends Cubit<AuthStatus> {
  Auth_Cubit() : super(AuthStatus.unknown);

  final login = login_repo();

  Future<void> checkUser() async {
    final access = await TokenStorage.get_accessToken();
    if (access != null && access.isNotEmpty) {
      emit(AuthStatus.authenticated);
    } else {
      emit(AuthStatus.unauthenticated);
    }
  }

  void markedAuthenticated() {
    emit(AuthStatus.authenticated);
  }

  Future<void> logout() async {
    final refresh = await TokenStorage.get_refreshToken();

    try {
      if (refresh != null && refresh.isNotEmpty) {
        await login.logout_repo(refresh: refresh);
      }
    } catch (e) {
      // Backend logout failed.
      // We still must log out locally.
    } finally {
      await TokenStorage.deleteAllToken();
      emit(AuthStatus.unauthenticated);
    }
  }
}
