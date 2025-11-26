import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:maozinhas_app/controllers/app_controller.dart';
import 'package:maozinhas_app/models/task.dart';
import 'package:maozinhas_app/app_constants.dart';
import 'package:maozinhas_app/ui/widgets/maozinhas_button.dart';

class CreateTaskScreen extends StatefulWidget {
  final Task? taskToEdit;

  const CreateTaskScreen({super.key, this.taskToEdit});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _category;
  late String _description;
  late int _points;
  late String _recurrence;

  @override
  void initState() {
    super.initState();
    _name = widget.taskToEdit?.name ?? '';
    _category = widget.taskToEdit?.category ?? TaskCategory.all.first;
    _description = widget.taskToEdit?.description ?? '';
    _points = widget.taskToEdit?.points ?? 10;
    _recurrence = widget.taskToEdit?.recurrence ?? 'daily';
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final task = widget.taskToEdit ?? Task(
        id: '',
        name: '',
        category: '',
        description: '',
        points: 0,
        recurrence: '',
      );

      task.name = _name;
      task.category = _category;
      task.description = _description;
      task.points = _points;
      task.recurrence = _recurrence;

      final controller = Provider.of<AppController>(context, listen: false);
      await controller.saveTask(task);

      if (!mounted) return;
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.taskToEdit == null ? 'Criar Nova Tarefa' : 'Editar Tarefa'),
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
                decoration: const InputDecoration(labelText: 'Nome da Tarefa'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'O nome é obrigatório.';
                  }
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(labelText: 'Categoria'),
                items: TaskCategory.all.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _category = newValue!;
                  });
                },
                onSaved: (value) => _category = value!,
              ),
              const SizedBox(height: 20),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Descrição (Opcional)'),
                maxLines: 3,
                onSaved: (value) => _description = value ?? '',
              ),
              const SizedBox(height: 20),
              TextFormField(
                initialValue: _points.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantidade de Pontos',
                  suffixIcon: Icon(Icons.star, color: Color(0xFFF4C645)),
                ),
                validator: (value) {
                  if (value == null || int.tryParse(value) == null || int.parse(value) <= 0) {
                    return 'Pontos inválidos.';
                  }
                  return null;
                },
                onSaved: (value) => _points = int.parse(value!),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _recurrence,
                decoration: const InputDecoration(labelText: 'Recorrência'),
                items: const [
                  DropdownMenuItem(value: 'daily', child: Text('Diária')),
                  DropdownMenuItem(value: 'weekly', child: Text('Semanal')),
                ],
                onChanged: (String? newValue) {
                  setState(() {
                    _recurrence = newValue!;
                  });
                },
                onSaved: (value) => _recurrence = value!,
              ),
              const SizedBox(height: 40),
              MaozinhasButton(
                text: widget.taskToEdit == null ? 'Salvar Tarefa' : 'Atualizar Tarefa',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
