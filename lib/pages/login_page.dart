import 'package:flutter/material.dart';

import 'dashboard_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  static const String route ='/login';

@override
  State<LoginPage> createState() => _LoginPageState();
  }

  class _LoginPageState extends State<LoginPage> {
    final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();
    bool _hidepassword = true;

    @override
    void dispose() {
      _emailController.dispose();
      _passwordController.dispose();
      super.dispose();
    }

    void _Login() {
      if (!_formkey.currentState!.validate()) return;

      //Later: call the TrekNepal API here with the email and password,
      //save the toker, then open the dashboard.
      Navigator.pushReplacement( context, DashboardPage.route);
    }
    void _showSoon(String message) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(context: Text(message)),
      );
    }

    @override
    Widget build(BuildContext context) {
      final colors = Theme.of(context).colorScheme;
      
      return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Welcome back'
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: colors.OnSurface,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _Label('Email',)
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputAction.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: 'you@example'),
                    validator: (value) {
                      final email = value?.trim() ?? '';
                      if (email.isEmpty) return 'Enter your email';
                      if (!email.contains('@') || !email.contains('.')) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  const _Label('Password'),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _hidepassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _login(),
                    decoration: InputDecoration(
                      hintText: 'Enter your password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          _hidepassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                        ),
                        onPressed: () =>
                        SetState(() => _hidepassword = !_hidepassword),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters'';
                      }
                      return null;
                    },
                  ),
                  Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                  style: TextButton.styleFrom(
                  foregroundColor: colors.onSurfaceVariant,
                  textStyle: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 12,
                  ),
                  ),
                  onPressed: () =>
                  _showSoon('Password reset will be added later'),
                  child: const Text('Forget password?),
                  ),
                  ),
                const SizedBox(height: 8),
                FilledButton(
               onPressed: _login,
                 child:  const Text('Sign in'),             
              ),
              const SizedBox(height: 12),
              OutlinedButton(
              // Later: add fingerprint Login with the local_auth package.

            )
          )
        ),
      )
    }
  }