class CommodityPrice {
  final String commodityId;
  final double currentPrice;
  final double previousPrice;
  final double percentageChange;
  final String marketLocation;

  CommodityPrice({
    required this.commodityId,
    required this.currentPrice,
    required this.previousPrice,
    required this.percentageChange,
    required this.marketLocation,
  });

  // TODO: Add fromJson, toJson, copyWith, equality checks
}

