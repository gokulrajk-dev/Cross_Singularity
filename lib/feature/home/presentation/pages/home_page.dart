import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:singularity/feature/attendance_log/presentation/pages/attendance_log_page.dart';
import 'package:singularity/feature/attendance_record/pages/attendance_record_page.dart';
import 'package:singularity/feature/auth/presentation/cubit/Auth_cubit.dart';
import 'package:singularity/feature/home/presentation/cubit/home_cubit.dart';
import 'package:singularity/feature/home/presentation/cubit/home_cubit_state.dart';
import 'package:singularity/feature/home/presentation/widgets/home_bottom_nav.dart';
import 'package:singularity/feature/overview/presentation/pages/overview_page.dart';
import 'package:singularity/feature/subjects/pages/subjects_page.dart';
import 'package:singularity/feature/timetable/presentation/pages/timetable_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<Auth_Cubit, AuthStatus>(
      listener: (context, status) {
        if (status == AuthStatus.unauthenticated) {
          context.go('/login');
        }
      },
      child: BlocBuilder<HomeCubit, HomeCubitState>(
        builder: (context, state) {
          final selectedIndex = state.selectedIndex;
          return Scaffold(
            appBar: AppBar(
              title: Text(state.pageTitles[selectedIndex]),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout),
                  tooltip: 'Logout',
                  onPressed: () {
                    context.read<Auth_Cubit>().logout();
                  },
                ),
              ],
            ),
            body: IndexedStack(
              index: selectedIndex,
              children: const [
                OverviewPage(),
                AttendanceLogPage(),
                AttendanceRecordView(),
                TimetablePage(),
                SubjectViews(isHome: false,),
                Center(child: Text('Profile Page')),
              ],
            ),
            bottomNavigationBar: HomeBottomNav(
              currentIndex: selectedIndex,
              onTap: (value) {
                context.read<HomeCubit>().change_index(value);
              },
            ),
          );
        },
      ),
    );
  }
}
