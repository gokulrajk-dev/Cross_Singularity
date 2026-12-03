import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:singularity/feature/auth/domain/repositories/login_repo.dart';
import 'package:singularity/feature/auth/presentation/cubit/Auth_cubit.dart';
import 'package:singularity/feature/auth/presentation/cubit/login_cubit_state.dart';
import 'package:singularity/shared/storage/token_Storage.dart';

class LoginCubit extends Cubit<LoginCubitState> {
  LoginCubit({required this.authCubit}) : super(LoginCubitState());

  final LoginRep = login_repo();
  final Auth_Cubit authCubit;

  void change_role(Userrole role) {
    emit(LoginCubitState(log: loginStatus.loading, role: role, err: state.err));
  }

  Future<void> Login({
    required String email,
    required String password,
    required String role,
    int? classid,
  }) async {
    emit(LoginCubitState(log: loginStatus.loading, role: state.role));

    try {
      final result = await LoginRep.Login_rep(
          email: email, password: password, role: role, classroom_id: classid);

      await TokenStorage.set_access_refreshToken(
          result["access"], result["refresh"]);

      authCubit.markedAuthenticated();

      emit(LoginCubitState(
          log: loginStatus.success, err: state.err, role: state.role));
    } catch (e) {
      emit(LoginCubitState(
          log: loginStatus.failed, err: e.toString(), role: state.role));
    }
  }
}
