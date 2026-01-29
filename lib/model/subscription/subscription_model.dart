class SubscriptionModel {
  final String identifier;
  final String title;
  final String description;
  final dynamic package;
  final String paymentType;
  final String currencyCode;
  final String priceInString;
  final double price;
  final String subscriptionPeriod;
  DateTime? dateOfPurchase;
  DateTime? dateOfExpiration;
  bool isPurchased;

  SubscriptionModel({
    required this.title,
    required this.priceInString,
    required this.currencyCode,
    required this.identifier,
    required this.price,
    required this.description,
    required this.paymentType,
    required this.package,
    required this.subscriptionPeriod,
    required this.isPurchased,
    this.dateOfPurchase,
    this.dateOfExpiration,
  });
}
