import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:singularity/feature/overview/data/repositories/overview_repositories.dart';
import 'package:singularity/feature/overview/presentation/cubit/overview_cubit_state.dart';
import 'package:singularity/shared/widget/status_class.dart';

class OverviewCubit extends Cubit<OverviewCubitState> {
  OverviewCubit() : super(OverviewCubitState());

  final collegeRepo = OverViewRepo();

  Future<void> init() async {
    await Future.wait([
      getCollege(),
    ]);
  }

  Future<void> getCollege() async {
    emit(state.copyWith(
      collegeStatus: ApiStatus.loading,
    ));

    try {
      final college = await collegeRepo.GetCollegeApi();

      emit(state.copyWith(
        collegeStatus: ApiStatus.success,
        college: college,
      ));
    } catch (e) {
      emit(state.copyWith(
        collegeStatus: ApiStatus.failed,
        err: e.toString(),
      ));
    }
  }
}
