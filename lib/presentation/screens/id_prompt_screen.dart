import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/string_validators.dart';
import '../../domain/usecases/load_thread_usecase.dart';
import '../thread_explorer/bloc/thread_explorer_bloc.dart';
import '../thread_explorer/view/thread_explorer_screen.dart';
import '../widgets/language_menu_button.dart';

class IdPromptScreen extends StatefulWidget {
  const IdPromptScreen({super.key});

  @override
  State<IdPromptScreen> createState() => _IdPromptScreenState();
}

class _IdPromptScreenState extends State<IdPromptScreen> {
  late final TextEditingController _controller = TextEditingController(
    text: '${AppConstants.defaultItemId}',
  );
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: const [
          LanguageMenuButton(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.promptIntro(
                  AppConstants.defaultItemId,
                  AppConstants.exampleCommentRootId,
                ),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: l10n.fieldItemIdLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (StringValidators.isBlank(value)) {
                    return l10n.validationEnterId;
                  }
                  if (!StringValidators.isValidItemIdInput(value)) {
                    return l10n.validationPositiveInteger;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
                child: Text(l10n.openThread),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
