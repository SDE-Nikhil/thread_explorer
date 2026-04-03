import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import '../../../domain/entities/story_search_hit.dart';
import '../../../domain/usecases/search_stories_usecase.dart';
import 'thread_explorer_screen.dart';

class SearchResultScreen extends StatelessWidget {
  const SearchResultScreen({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final useCase = context.read<SearchStoriesUseCase>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.searchResultsTitle(query))),
      body: FutureBuilder<List<StorySearchHit>>(
        future: useCase.call(query, 0),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.searchCouldNotLoad,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            );
          }

          final hits = snapshot.data!;
          if (hits.isEmpty) {
            return Center(
              child: Text(
                l10n.searchNoResults,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }

          return ListView.builder(
            itemCount: hits.length,
            itemBuilder: (context, index) {
              final hit = hits[index];
              return ListTile(
                title: Text(hit.title),
                subtitle: hit.subtitle != null ? Text(hit.subtitle!) : null,
                isThreeLine: hit.subtitle != null,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => ThreadExplorerScreen(itemId: hit.threadId),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
