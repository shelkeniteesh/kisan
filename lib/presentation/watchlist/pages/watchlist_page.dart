import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisan/di/injection.dart';
import 'package:kisan/domain/usecases/get_watchlist_usecase.dart';
import 'package:kisan/domain/usecases/add_watchlist_item_usecase.dart';
import 'package:kisan/domain/usecases/remove_watchlist_item_usecase.dart';
import 'package:kisan/presentation/watchlist/bloc/watchlist_bloc.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchlistBloc(
        getWatchlistUseCase: getIt<GetWatchlistUseCase>(),
        addWatchlistItemUseCase: getIt<AddWatchlistItemUseCase>(),
        removeWatchlistItemUseCase: getIt<RemoveWatchlistItemUseCase>(),
      )..add(FetchWatchlistEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Watchlist'),
        ),
        body: BlocBuilder<WatchlistBloc, WatchlistState>(
          builder: (context, state) {
            if (state is WatchlistLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WatchlistLoaded) {
              if (state.items.isEmpty) {
                return const Center(child: Text('Your watchlist is empty.'));
              }
              return ListView.builder(
                itemCount: state.items.length,
                itemBuilder: (context, index) {
                  final item = state.items[index];
                  return ListTile(
                    title: Text('Commodity ID: ${item.commodityId}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        context
                            .read<WatchlistBloc>()
                            .add(RemoveFromWatchlistEvent(item.commodityId));
                      },
                    ),
                  );
                },
              );
            } else if (state is WatchlistError) {
              return Center(child: Text(state.message));
            } else {
              return const Center(child: Text('Loading watchlist...'));
            }
          },
        ),
      ),
    );
  }
}
