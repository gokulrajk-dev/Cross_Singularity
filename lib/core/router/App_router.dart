import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:singularity/core/router/auth_refresh_listenable.dart';
import 'package:singularity/feature/attendance_log/presentation/cubit/attendance_log_cubit.dart';
import 'package:singularity/feature/auth/presentation/cubit/Auth_cubit.dart';
import 'package:singularity/feature/auth/presentation/cubit/login_cubit.dart';
import 'package:singularity/feature/auth/presentation/pages/login_page.dart';
import 'package:singularity/feature/home/presentation/cubit/home_cubit.dart';
import 'package:singularity/feature/home/presentation/pages/home_page.dart';
import 'package:singularity/feature/splash/splash.dart';
import 'package:singularity/feature/subjects/cubit/subjects_cubit.dart';

GoRouter createRoute({
  required Auth_Cubit authCubit,
  required AuthRefreshListenable refreshListenable,
}) {
  return GoRouter(
      refreshListenable: refreshListenable,
      initialLocation: "/splash",
      redirect: (context, state) {
        final status = authCubit.state;
        final location = state.matchedLocation;

        final isSplash = location == "/splash";
        final isLogin = location == "/login";

        if (status == AuthStatus.unknown) {
          return isSplash ? null : "/splash";
        }

        if (status == AuthStatus.authenticated) {
          if (isSplash || isLogin) {
            return "/home";
          }
          return null;
        }

        if (status == AuthStatus.unauthenticated) {
          if (!isLogin) {
            return "/login";
          }
          return null;
        }
        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const Splash(),
        ),
        GoRoute(
            path: '/login',
            builder: (context, state) => BlocProvider(
                  create: (context) => LoginCubit(authCubit: authCubit),
                  child: const LoginPage(),
                )),
        GoRoute(
          path: '/home',
          builder: (context, state) {
            return MultiBlocProvider(providers: [
              BlocProvider<Auth_Cubit>.value(
                value: authCubit,
              ),
              BlocProvider(create: (context)=>SubjectCubit()..getSubject()),
              BlocProvider(
                  create: (context) =>
                      AttendanceLogRecordCubit()..getAttendanceLogRecord()),
              BlocProvider<HomeCubit>(create: (context) => HomeCubit())
            ], child: const HomePage());
          },
        ),
      ]);
}
