import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/load_thread_usecase.dart';
import '../thread_explorer/bloc/thread_explorer_bloc.dart';
import '../thread_explorer/view/thread_explorer_screen.dart';

/// Entry view: choose an item id, then push the thread explorer (MVVM + Bloc).
class IdPromptScreen extends StatefulWidget {
  const IdPromptScreen({super.key});

  @override
  State<IdPromptScreen> createState() => _IdPromptScreenState();
}

class _IdPromptScreenState extends State<IdPromptScreen> {
  final _controller = TextEditingController(text: '32540883');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final id = int.parse(_controller.text.trim());
    final loadThread = context.read<LoadThreadUseCase>();
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => BlocProvider(
          create: (_) => ThreadExplorerBloc(
            loadThread: loadThread,
            itemId: id,
          ),
          child: ThreadExplorerScreen(itemId: id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HN Thread Explorer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Enter a Hacker News item id (story or comment). '
                'Try 32540883 for a large thread or 166666 per the brief.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Story / item ID',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) {
                    return 'Enter an id';
                  }
                  final n = int.tryParse(v);
                  if (n == null || n <= 0) {
                    return 'Enter a positive integer';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
                child: const Text('Open thread'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
