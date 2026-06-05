import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisan/di/injection.dart';
import 'package:kisan/domain/usecases/get_commodities_usecase.dart';
import 'package:kisan/presentation/home/bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(
        getCommoditiesUseCase: getIt<GetCommoditiesUseCase>(),
      )..add(FetchHomeDataEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Kisan Dashboard'),
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeLoaded) {
              return ListView.builder(
                itemCount: state.commodities.length,
                itemBuilder: (context, index) {
                  final commodity = state.commodities[index];
                  return ListTile(
                    title: Text(commodity.name),
                    subtitle: Text(commodity.category),
                    trailing: const Icon(Icons.chevron_right),
                  );
                },
              );
            } else if (state is HomeError) {
              return Center(child: Text(state.message));
            } else {
              return const Center(child: Text('Welcome to Kisan'));
            }
          },
        ),
      ),
    );
  }
}

