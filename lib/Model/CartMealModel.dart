class CartMealModel {
  final String? name;
  final List<String>? photos;
  final int? price;
  final bool? pickUp;
  final bool? delivery;
  final bool? direct;
  final bool? notdirect;
  final String? ingredients;
  final String? details;
  final String? chefName;
  final String? idMeals;
  final String? note;
   int? quantity;
   int? totalPrice;

  CartMealModel({

    this.name,
    this.photos,
    this.price,
    this.pickUp,
    this.delivery,
    this.direct,
    this.notdirect,
    this.ingredients,
    this.details,
    this.chefName,
    this.idMeals,
    this.note,
    this.quantity ,
    this.totalPrice,
  });
}
