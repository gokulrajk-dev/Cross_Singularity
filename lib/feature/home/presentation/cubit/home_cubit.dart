import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:singularity/feature/home/presentation/cubit/home_cubit_state.dart';

class HomeCubit extends Cubit<HomeCubitState> {
  HomeCubit() : super(HomeCubitState());

  void change_index(int index) {
    emit(
      HomeCubitState(selectedIndex: index, pageTitles: state.pageTitles),
    );
  }
}
