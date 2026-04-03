import 'package:flutter/material.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import '../../core/constants/app_constants.dart';
import '../thread_explorer/view/thread_explorer_screen.dart';
import '../thread_explorer/view/search_result_screen.dart';
import '../widgets/language_menu_button.dart';

class IdPromptScreen extends StatefulWidget {
  const IdPromptScreen({super.key});

  @override
  State<IdPromptScreen> createState() => _IdPromptScreenState();
}

class _IdPromptScreenState extends State<IdPromptScreen> {
  late final TextEditingController _controller = TextEditingController(text: '${AppConstants.defaultItemId}');
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final input = _controller.text.trim();
    if (input.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.validationEnterId)),
      );
      return;
    }

    final isNumeric = RegExp(r'^\d+$').hasMatch(input);

    if (isNumeric) {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => ThreadExplorerScreen(itemId: int.parse(input)),
        ),
      );
    } else {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => SearchResultScreen(query: input),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle), actions: const [LanguageMenuButton()]),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.promptIntro(AppConstants.defaultItemId, AppConstants.exampleCommentRootId), style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 24),
              TextFormField(
                controller: _controller,
                decoration: InputDecoration(labelText: l10n.fieldItemIdLabel, border: const OutlineInputBorder()),
                keyboardType: TextInputType.text,
                // validator: (value) {
                //   if (StringValidators.isBlank(value)) {
                //     return l10n.validationEnterId;
                //   }
                //   if (!StringValidators.isValidItemIdInput(value)) {
                //     return l10n.validationPositiveInteger;
                //   }
                //   return null;
                // },
              ),
              const SizedBox(height: 16),
              FilledButton(onPressed: _submit, child: Text(l10n.openThread)),
            ],
          ),
        ),
      ),
    );
  }
}
