import 'package:singularity/all_models/College.dart';
import 'package:singularity/feature/attendance_record/data/StudentEnrollment.dart';
import 'package:singularity/shared/widget/status_class.dart';

class OverviewCubitState {
  final ApiStatus collegeStatus;
  final College? college;

  final String err;

  OverviewCubitState({
    this.collegeStatus = ApiStatus.init,
    this.college,

    this.err = "",
  });

  // copyWith method
  OverviewCubitState copyWith({
    ApiStatus? collegeStatus,

    College? college,
    List<StudentEnrollment>? studentEnroll,
    String? err,
  }) {
    return OverviewCubitState(
      collegeStatus: collegeStatus ?? this.collegeStatus,
      college: college ?? this.college,

      err: err ?? this.err,
    );
  }
}