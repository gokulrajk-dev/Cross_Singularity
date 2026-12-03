import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:singularity/feature/overview/data/repositories/overview_repositories.dart';
import 'package:singularity/feature/overview/presentation/cubit/overview_cubit_state.dart';
import 'package:singularity/shared/widget/status_class.dart';

class OverviewCubit extends Cubit<OverviewCubitState> {
  OverviewCubit() : super(OverviewCubitState());

  final collegeRepo = OverViewRepo();

  Future<void> getCollege() async {
    try {
      final college = await collegeRepo.GetCollegeApi();
      emit(OverviewCubitState(
          status: ApiStatus.success, college: college, err: state.err));
    } catch (e) {
      emit(OverviewCubitState(status: ApiStatus.success, err: state.err));
    }
  }
}
