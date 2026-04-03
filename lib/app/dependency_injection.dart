import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/datasources/hn_remote_datasource.dart';
import '../data/repositories/thread_repository_impl.dart';
import '../domain/repositories/thread_repository.dart';
import '../domain/usecases/load_thread_usecase.dart';
import '../domain/usecases/search_stories_usecase.dart';

/// Composes Data + Domain dependencies for the presentation layer (Clean Architecture).
class AppDependencyScope extends StatelessWidget {
  const AppDependencyScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<HnRemoteDataSource>(
      create: (_) => HnRemoteDataSource(),
      dispose: (ds) => ds.close(),
      child: RepositoryProvider<ThreadRepository>(
        create: (c) =>
            ThreadRepositoryImpl(remote: c.read<HnRemoteDataSource>()),
        child: RepositoryProvider<LoadThreadUseCase>(
          create: (c) => LoadThreadUseCase(c.read<ThreadRepository>()),
          child: RepositoryProvider<SearchStoriesUseCase>(
            create: (c) => SearchStoriesUseCase(c.read<ThreadRepository>()),
            child: child,
          ),
        ),
      ),
    );
  }
}
