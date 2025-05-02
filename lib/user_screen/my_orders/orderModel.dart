class OrderModel {
  final String title;
  final String price;
  final String items;
  final String orderNumber;
  final String status;
  final bool isTrack;

  OrderModel( {
    required this.title,
    required this.price,
    required this.items,
    required this.orderNumber,
    required this.status,
    required this.isTrack
  });
}