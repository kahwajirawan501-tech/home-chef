class FilterOptions {
  final double? minRating; // مثال: 3.5 يعني من 3.5 فأعلى
  final int? minPrice;     // للوجبات فقط
  final int? maxPrice;     // للوجبات فقط

  const FilterOptions({this.minRating, this.minPrice, this.maxPrice});

  bool get hasAny =>
      minRating != null || minPrice != null || maxPrice != null;
}
