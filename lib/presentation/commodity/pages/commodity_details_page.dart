import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisan/di/injection.dart';
import 'package:kisan/domain/usecases/get_commodity_by_id_usecase.dart';
import 'package:kisan/presentation/commodity/bloc/commodity_bloc.dart';

class CommodityDetailsPage extends StatelessWidget {
  final String commodityId;

  const CommodityDetailsPage({super.key, required this.commodityId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommodityBloc(
        getCommodityByIdUseCase: getIt<GetCommodityByIdUseCase>(),
      )..add(FetchCommodityDetailsEvent(commodityId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Commodity Details'),
        ),
        body: BlocBuilder<CommodityBloc, CommodityState>(
          builder: (context, state) {
            if (state is CommodityLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CommodityLoaded) {
              final commodity = state.commodity;
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Icon(Icons.agriculture, size: 100, color: Theme.of(context).primaryColor),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      commodity.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    Text(commodity.category),
                    const SizedBox(height: 20),
                    const Text('Price Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const ListTile(
                      title: Text('Current Price'),
                      trailing: Text('\$40.00'), // Mock price
                    ),
                    const ListTile(
                      title: Text('Minimum Price'),
                      trailing: Text('\$35.00'), // Mock price
                    ),
                    const ListTile(
                      title: Text('Maximum Price'),
                      trailing: Text('\$45.00'), // Mock price
                    ),
                    const Divider(),
                    const Text('Charts (Mock)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    const Center(child: Text('Chart placeholder')),
                  ],
                ),
              );
            } else if (state is CommodityError) {
              return Center(child: Text(state.message));
            } else {
              return const Center(child: Text('Loading details...'));
            }
          },
        ),
      ),
    );
  }
}

