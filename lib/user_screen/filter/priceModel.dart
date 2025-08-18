class PriceRange {
  final String label; // للعرض
  final int? min;     // الحد الأدنى
  final int? max;     // الحد الأقصى

  PriceRange({required this.label, this.min, this.max});
}

final List<PriceRange> priceRanges = [
  PriceRange(label: "0 - 50", min: 0, max: 50),
  PriceRange(label: "50 - 100", min: 50, max: 100),
  PriceRange(label: "100+", min: 100, max: null),
];
