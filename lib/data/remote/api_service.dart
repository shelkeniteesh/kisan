class ApiService {
  // TODO: Implement actual API calls using retrofit or manual dio calls
  // For now, returning mock data

  Future<List<dynamic>> getCommodities() async {
    // Mocking API response
    await Future.delayed(const Duration(seconds: 1));
    return [
      {'id': '1', 'name': 'Onion', 'category': 'Vegetable', 'imageUrl': null},
      {'id': '2', 'name': 'Tomato', 'category': 'Vegetable', 'imageUrl': null},
      {'id': '3', 'name': 'Potato', 'category': 'Vegetable', 'imageUrl': null},
      {'id': '4', 'name': 'Wheat', 'category': 'Grain', 'imageUrl': null},
      {'id': '5', 'name': 'Rice', 'category': 'Grain', 'imageUrl': null},
    ];
  }

  Future<dynamic> getCommodityById(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'id': id,
      'name': 'Mock Commodity',
      'category': 'Mock Category',
      'imageUrl': null
    };
  }

  Future<List<dynamic>> getMarkets() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {
        'id': 'm1',
        'name': 'Azadpur Mandi',
        'district': 'North Delhi',
        'state': 'Delhi'
      },
      {
        'id': 'm2',
        'name': 'Vashi Mandi',
        'district': 'Navi Mumbai',
        'state': 'Maharashtra'
      },
    ];
  }

  Future<List<dynamic>> getStates() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {'id': 's1', 'name': 'Maharashtra'},
      {'id': 's2', 'name': 'Karnataka'},
      {'id': 's3', 'name': 'Gujarat'},
      {'id': 's4', 'name': 'Punjab'},
      {'id': 's5', 'name': 'Haryana'},
    ];
  }

  Future<List<dynamic>> getPrices() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {
        'commodityId': '1',
        'currentPrice': 40.0,
        'previousPrice': 35.0,
        'percentageChange': 14.2,
        'marketLocation': 'Azadpur'
      },
      {
        'commodityId': '2',
        'currentPrice': 25.0,
        'previousPrice': 28.0,
        'percentageChange': -10.7,
        'marketLocation': 'Vashi'
      },
    ];
  }

  Future<List<dynamic>> getPriceHistory(String commodityId) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {'date': '2023-06-01', 'price': 35.0},
      {'date': '2023-06-02', 'price': 37.0},
      {'date': '2023-06-03', 'price': 40.0},
    ];
  }
}
