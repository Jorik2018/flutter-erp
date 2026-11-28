import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/authentication/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/login/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/ui/registration_form/registor_screen.dart';

class LoginForm extends StatefulWidget {
  final UserRepository userRepository;

  const LoginForm({super.key, required this.userRepository});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is FailureState) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text('Could not sign in. Check your credentials.'),
                backgroundColor: Colors.red,
              ),
            );
        }
        if (state is SuccessState) {
          context.read<AuthenticationBloc>().add(const LoggedInEvent());
        }
      },
      builder: (context, state) {
        final isLoading = state is LoadingState;
        return Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Enter an email'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Enter a password'
                    : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isLoading ? null : _onSubmitted,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Login'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          RegistorScreen(userRepository: widget.userRepository),
                    ),
                  );
                },
                child: const Text('Create an account'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onSubmitted() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<LoginBloc>().add(
      SignInWithCredentials(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }
}
