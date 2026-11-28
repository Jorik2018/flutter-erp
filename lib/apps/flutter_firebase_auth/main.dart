import 'package:material_ui/material_ui.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/authentication/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_erp/apps/flutter_firebase_auth/ui/comman/splash_screen.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/ui/home_screen.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/ui/login_form/login_screen.dart';

void main() {
  runApp(const FirebaseAuthApp());
}

class FirebaseAuthApp extends StatefulWidget {
  const FirebaseAuthApp({super.key});

  @override
  State<FirebaseAuthApp> createState() => _FirebaseAuthAppState();
}

class _FirebaseAuthAppState extends State<FirebaseAuthApp> {
  final UserRepository _userRepository = UserRepository();
  late final AuthenticationBloc _authenticationBloc;

  @override
  void initState() {
    _authenticationBloc = AuthenticationBloc(userRepository: _userRepository);
    super.initState();
    _authenticationBloc.add(const AppStartedEvent());
  }

  @override
  void dispose() {
    _authenticationBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _authenticationBloc,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocBuilder(
          bloc: _authenticationBloc,
          builder: (BuildContext context, AuthenticationState state) {
            if (state is UnInitializedState) {
              return SplashScreen();
            }
            if (state is AuthenticatedState) {
              return HomeScreen(email: state.email ?? '');
            }

            if (state is UnAuthenticatedState) {
              return LoginScreen(userRepository: _userRepository);
            }

            return Container();
          },
        ),
      ),
    );
  }
}
