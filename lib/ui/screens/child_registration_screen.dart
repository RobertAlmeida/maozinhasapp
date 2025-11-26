import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/child.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';
import 'package:maozinhas_app/ui/widgets/app_utils.dart';
import 'package:maozinhas_app/ui/widgets/maozinhas_button.dart';
import 'package:provider/provider.dart';

class ChildRegistrationScreen extends StatefulWidget {
  const ChildRegistrationScreen({super.key});

  @override
  State<ChildRegistrationScreen> createState() => _ChildRegistrationScreenState();
}

class _ChildRegistrationScreenState extends State<ChildRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  int _age = 5;
  String _selectedColor = AppColors.primaryBlue.value.toRadixString(16);

  final List<Color> _avatarColors = [
    AppColors.primaryBlue,
    AppColors.secondaryGreen,
    AppColors.accentYellow,
    Colors.pink,
    Colors.purple,
  ];

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newChild = Child(
        id: '', // ID will be generated in the service
        name: _name,
        age: _age,
        avatarColor: '0xFF$_selectedColor',
      );

      final controller = Provider.of<AppController>(context, listen: false);
      await controller.saveChild(newChild);
      await controller.selectChild(newChild); // Select the newly created child

      if (!mounted) return;
      context.go('/parent-home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro da Criança'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'Quem vai usar o Mãozinhas?',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Avatar Preview
              Center(
                child: AppUtils.mascote(
                  Color(int.parse('0xFF$_selectedColor')),
                  size: 100,
                ),
              ),
              const SizedBox(height: 30),
              // Name Field
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nome da criança',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'O nome é obrigatório.';
                  }
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 20),
              // Age Field
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Idade',
                  prefixIcon: Icon(Icons.cake),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Idade inválida.';
                  }
                  return null;
                },
                onSaved: (value) => _age = int.parse(value!),
                initialValue: _age.toString(),
              ),
              const SizedBox(height: 30),
              Text(
                'Escolha um avatar (Mãozinha Colorida)',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              // Color Picker
              Wrap(
                spacing: 15.0,
                runSpacing: 15.0,
                alignment: WrapAlignment.center,
                children: _avatarColors.map((color) {
                  final colorHex = color.value.toRadixString(16);
                  final isSelected = _selectedColor == colorHex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColor = colorHex;
                      });
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(color: AppColors.textDarkGray, width: 4)
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 40),
              MaozinhasButton(
                text: 'Continuar',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
