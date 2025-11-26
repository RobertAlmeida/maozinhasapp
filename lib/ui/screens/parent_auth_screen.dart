import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas/controllers/app_controller.dart';
import 'package:maozinhas/ui/theme/app_colors.dart';
import 'package:maozinhas/ui/widgets/maozinhas_button.dart';
import 'package:provider/provider.dart';

class ParentAuthScreen extends StatefulWidget {
  const ParentAuthScreen({super.key});

  @override
  State<ParentAuthScreen> createState() => _ParentAuthScreenState();
}

class _ParentAuthScreenState extends State<ParentAuthScreen> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  bool _isLogin = true;
  bool _isNewUser = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Mock authentication logic
      if (_isLogin) {
        // Mock successful login, navigate to parent home
        context.go('/parent-home');
      } else {
        // Mock successful sign up, navigate to child registration
        context.go('/child-registration');
      }
    }
  }

  void _back() {
    context.go('/kid-home');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Provider.of<AppController>(context, listen: false);

    if (controller.currentChild != null) {
      _isNewUser = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_isLogin ? 'Entrar' : 'Criar Conta'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  'Sou responsável',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: AppColors.primaryBlue,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || !value.contains('@')) {
                      return 'Por favor, insira um email válido.';
                    }
                    return null;
                  },
                  onSaved: (value) => _email = value!,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Senha',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'A senha deve ter pelo menos 6 caracteres.';
                    }
                    return null;
                  },
                  onSaved: (value) => _password = value!,
                ),
                const SizedBox(height: 40),
                MaozinhasButton(
                  text: _isLogin ? 'Entrar' : 'Criar Conta',
                  onPressed: _submit,
                ),
                const SizedBox(height: 40),
                if (_isNewUser = false) ...[
                  MaozinhasButton(
                    text: "Voltar",
                    onPressed: _back,
                  ),
                  const SizedBox(height: 20),
                ],
                TextButton(
                  onPressed: () {
                    setState(() {
                      _isLogin = !_isLogin;
                    });
                  },
                  child: Text(
                    _isLogin
                        ? 'Não tem conta? Crie uma!'
                        : 'Já tem conta? Faça login!',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
