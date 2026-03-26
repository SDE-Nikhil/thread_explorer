import 'package:flutter/material.dart';

import 'app/dependency_injection.dart';
import 'presentation/screens/id_prompt_screen.dart';

void main() {
  runApp(const AppDependencyScope(child: ThreadExplorerApp()));
}

class ThreadExplorerApp extends StatelessWidget {
  const ThreadExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HN Thread Explorer',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange), useMaterial3: true),
      home: const IdPromptScreen(),
    );
  }
}
