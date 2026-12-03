import 'package:singularity/all_models/College.dart';
import 'package:singularity/shared/widget/status_class.dart';

class OverviewCubitState {
  final ApiStatus status;
  final College? college;
  final String err;

  OverviewCubitState(
      {this.status = ApiStatus.init, this.college, this.err = ""});
}
