import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisan/di/injection.dart';
import 'package:kisan/domain/usecases/get_markets_usecase.dart';
import 'package:kisan/presentation/market/bloc/market_bloc.dart';

class MarketsPage extends StatelessWidget {
  const MarketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MarketBloc(
        getMarketsUseCase: getIt<GetMarketsUseCase>(),
      )..add(FetchMarketsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Markets'),
        ),
        body: BlocBuilder<MarketBloc, MarketState>(
          builder: (context, state) {
            if (state is MarketLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is MarketLoaded) {
              return ListView.builder(
                itemCount: state.markets.length,
                itemBuilder: (context, index) {
                  final market = state.markets[index];
                  return ListTile(
                    title: Text(market.name),
                    subtitle: Text('${market.district}, ${market.state}'),
                    trailing: const Icon(Icons.chevron_right),
                  );
                },
              );
            } else if (state is MarketError) {
              return Center(child: Text(state.message));
            } else {
              return const Center(child: Text('No markets found'));
            }
          },
        ),
      ),
    );
  }
}

