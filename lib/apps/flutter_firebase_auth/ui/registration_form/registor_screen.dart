import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/registration/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/ui/registration_form/registor_form.dart';

class RegistorScreen extends StatefulWidget {
  final UserRepository userRepository;

  const RegistorScreen({super.key, required this.userRepository});
  @override
  State<RegistorScreen> createState() => _RegistorScreenState();
}

class _RegistorScreenState extends State<RegistorScreen> {
  late final RegistrationBloc _registrationBloc;

  @override
  void initState() {
    super.initState();
    _registrationBloc = RegistrationBloc(userRepository: widget.userRepository);
  }

  @override
  void dispose() {
    _registrationBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registration")),
      body: BlocProvider<RegistrationBloc>.value(
        value: _registrationBloc,
        child: const RegistorFrom(),
      ),
    );
  }
}
