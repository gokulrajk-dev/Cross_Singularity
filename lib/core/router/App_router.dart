import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:singularity/feature/auth/presentation/cubit/login_cubit.dart';
import 'package:singularity/feature/auth/presentation/pages/login_page.dart';
import 'package:singularity/feature/home/presentation/pages/home_page.dart';
import 'package:singularity/feature/splash/splash.dart';


final router = GoRouter(initialLocation: "/splash", routes: [
  GoRoute(
    path: '/splash',
    builder: (context, state) => const Splash(),
  ),
  GoRoute(
      path: '/login',
      builder: (context, state) => BlocProvider(
            create: (context) => LoginCubit(),
            child: const LoginPage(),
          )),
  GoRoute(
    path: '/home',
    builder: (context, state) => const HomePage(),
  ),
]);

