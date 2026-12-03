import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:singularity/core/router/App_router.dart';
import 'package:singularity/core/router/auth_refresh_listenable.dart';
import 'package:singularity/feature/auth/presentation/cubit/Auth_cubit.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await dotenv.load(fileName: ".env");

  runApp(const Root());
}


class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late final Auth_Cubit authcubit;
  late final GoRouter route;
  @override
  void initState() {
    authcubit = Auth_Cubit();
    
    route = createRoute(authCubit: authcubit,refreshListenable: AuthRefreshListenable(authcubit.stream));

    authcubit.checkUser();

    super.initState();
  }

  @override
  void dispose() {
    route.dispose();
    authcubit.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Ai Attendance",
      routerConfig: route,
    );
  }
}
