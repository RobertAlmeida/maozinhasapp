// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maozinhas/controllers/app_controller.dart';
import 'package:maozinhas/ui/theme/app_colors.dart';
import 'package:maozinhas/ui/widgets/app_utils.dart';
import 'package:maozinhas/ui/widgets/maozinhas_button.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late int _age;
  late String _selectedColor;

  final List<Color> _avatarColors = [
    AppColors.primaryBlue,
    AppColors.secondaryGreen,
    AppColors.accentYellow,
    Colors.pink,
    Colors.purple,
  ];

@override
  void initState() {
    super.initState();
    final child =
        Provider.of<AppController>(context, listen: false).currentChild;

    _name = child?.name ?? '';
    _age = child?.age ?? 5;

    // Avatar seguro
    if (child?.avatarColor != null && child!.avatarColor.length >= 10) {
      // remove o "0xFF"
      _selectedColor = child.avatarColor.substring(4);
    } else {
      // fallback seguro
      _selectedColor = AppColors.primaryBlue.value.toRadixString(16);
    }
  }


  void _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final controller = Provider.of<AppController>(context, listen: false);

      final avatar = '0xFF$_selectedColor';

      await controller.updateChildProfile(
        _name,
        _age,
        avatar,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil atualizado com sucesso!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = Provider.of<AppController>(context);
    final child = controller.currentChild;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Editar Perfil da Criança',
              style: theme.textTheme.headlineSmall),
          const SizedBox(height: 20),
          Center(
            child: AppUtils.mascote(
              Color(int.parse('0xFF$_selectedColor')),
              size: 80,
            ),
          ),
          const SizedBox(height: 20),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  initialValue: _name,
                  decoration:
                      const InputDecoration(labelText: 'Nome da criança'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'O nome é obrigatório.';
                    }
                    return null;
                  },
                  onSaved: (value) => _name = value!,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  initialValue: _age.toString(),
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Idade'),
                  validator: (value) {
                    if (value == null ||
                        int.tryParse(value) == null ||
                        int.parse(value) <= 0) {
                      return 'Idade inválida.';
                    }
                    return null;
                  },
                  onSaved: (value) => _age = int.parse(value!),
                ),
                const SizedBox(height: 30),
                Text(
                  'Trocar Avatar',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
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
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(
                                  color: AppColors.textDarkGray, width: 3)
                              : null,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 40),
                MaozinhasButton(
                  text: 'Salvar Perfil',
                  onPressed: _saveProfile,
                ),
              ],
            ),
          ),
          const Divider(height: 50),
          Text('Configurações do App', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 10),
          ListTile(
            title: const Text('Notificações'),
            trailing: Switch(
              value: true, // Mock value
              onChanged: (value) {
                // Mock logic
              },
            ),
          ),
          ListTile(
            title: const Text('Tema'),
            trailing: DropdownButton<ThemeMode>(
              value: ThemeMode.light, // Mock value
              items: const [
                DropdownMenuItem(value: ThemeMode.light, child: Text('Claro')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Escuro')),
              ],
              onChanged: (ThemeMode? newValue) {
                // Mock logic
              },
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text('Sobre o App'),
            trailing: const Icon(Icons.info_outline),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Mãozinhas',
                applicationVersion: '1.0.0',
                applicationLegalese:
                    '© 2023 Mãozinhas. Todos os direitos reservados.',
              );
            },
          ),
          ListTile(
            title: const Text('Sair (Voltar para Login)'),
            trailing: const Icon(Icons.logout, color: AppColors.errorRed),
            onTap: () {
              context.go('/parent-auth');
            },
          ),
        ],
      ),
    );
  }
}
