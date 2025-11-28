class TicketItemModel {
  final String title;
  final String dayText;
  final int dayCount;
  final String description;
  final String price;
  final String discount;
  final String discountPercentage;
  final String extraInfo;
  final String finalPrice;
  final String finalDiscount;

  TicketItemModel({
    required this.title,
    required this.dayText,
    required this.dayCount,
    required this.description,
    required this.price,
    required this.discount,
    required this.discountPercentage,
    required this.extraInfo,
    required this.finalDiscount,
    required this.finalPrice,
  });
}
