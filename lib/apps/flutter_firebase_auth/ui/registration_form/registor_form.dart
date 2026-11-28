import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/authentication/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/bloc/registration/bloc.dart';

class RegistorFrom extends StatefulWidget {
  const RegistorFrom({super.key});

  @override
  State<RegistorFrom> createState() => _RegistorFromState();
}

class _RegistorFromState extends State<RegistorFrom> {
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
    return BlocConsumer<RegistrationBloc, RegistrationState>(
      listener: (context, state) {
        if (state is FailureState) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(
                content: Text('Could not create the account.'),
                backgroundColor: Colors.red,
              ),
            );
        }
        if (state is SuccessState) {
          context.read<AuthenticationBloc>().add(const LoggedInEvent());
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final isLoading = state is RegistrationLoadingState;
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
                validator: (value) => (value == null || value.length < 6)
                    ? 'Use at least 6 characters'
                    : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: isLoading ? null : _onSubmit,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Register'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onSubmit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<RegistrationBloc>().add(
      SignUpWithCredentials(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      ),
    );
  }
}
