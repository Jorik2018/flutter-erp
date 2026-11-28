import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/ui/login_form/login_form.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/login/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';

class LoginScreen extends StatefulWidget {
  final UserRepository userRepository;
  const LoginScreen({super.key, required this.userRepository});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginBloc _loginBloc;

  @override
  void initState() {
    super.initState();
    _loginBloc = LoginBloc(userRepository: widget.userRepository);
  }

  @override
  void dispose() {
    _loginBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: BlocProvider<LoginBloc>.value(
        value: _loginBloc,
        child: LoginForm(userRepository: widget.userRepository),
      ),
    );
  }
}
