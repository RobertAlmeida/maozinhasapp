import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/reward.dart';
import 'package:maozinhas_app/ui/widgets/maozinhas_button.dart';

class CreateRewardScreen extends StatefulWidget {
  final Reward? rewardToEdit;

  const CreateRewardScreen({super.key, this.rewardToEdit});

  @override
  State<CreateRewardScreen> createState() => _CreateRewardScreenState();
}

class _CreateRewardScreenState extends State<CreateRewardScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late int _cost;
  late String _icon;

  final List<String> _iconOptions = ['gamepad', 'movie', 'restaurant', 'toys', 'cake'];

  @override
  void initState() {
    super.initState();
    _name = widget.rewardToEdit?.name ?? '';
    _cost = widget.rewardToEdit?.cost ?? 50;
    _icon = widget.rewardToEdit?.icon ?? _iconOptions.first;
  }

  IconData _getIconForReward(String iconName) {
    switch (iconName) {
      case 'gamepad':
        return Icons.gamepad;
      case 'movie':
        return Icons.movie;
      case 'restaurant':
        return Icons.restaurant;
      case 'toys':
        return Icons.toys;
      case 'cake':
        return Icons.cake;
      default:
        return Icons.card_giftcard;
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final reward = widget.rewardToEdit ?? Reward(
        id: '',
        name: '',
        cost: 0,
        icon: '',
      );

      reward.name = _name;
      reward.cost = _cost;
      reward.icon = _icon;

      final controller = Provider.of<AppController>(context, listen: false);
      await controller.saveReward(reward);

      if (!mounted) return;
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.rewardToEdit == null ? 'Criar Nova Recompensa' : 'Editar Recompensa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                initialValue: _name,
                decoration: const InputDecoration(labelText: 'Nome da Recompensa'),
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
                initialValue: _cost.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Preço em Pontos',
                  suffixIcon: Icon(Icons.star, color: Color(0xFFF4C645)),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Preço inválido.';
                  }
                  return null;
                },
                onSaved: (value) => _cost = int.parse(value!),
              ),
              const SizedBox(height: 30),
              Text(
                'Escolha um Ícone',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 15.0,
                runSpacing: 15.0,
                alignment: WrapAlignment.center,
                children: _iconOptions.map((iconName) {
                  final isSelected = _icon == iconName;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _icon = iconName;
                      });
                    },
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: isSelected ? Theme.of(context).colorScheme.secondary.withOpacity(0.3) : Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(color: Theme.of(context).colorScheme.secondary, width: 3)
                            : null,
                      ),
                      child: Icon(
                        _getIconForReward(iconName),
                        color: Theme.of(context).colorScheme.secondary,
                        size: 30,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 40),
              MaozinhasButton(
                text: widget.rewardToEdit == null ? 'Salvar Recompensa' : 'Atualizar Recompensa',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
