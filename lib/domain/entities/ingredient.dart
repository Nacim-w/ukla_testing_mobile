class Ingredient {
  final String name;
  final double? quantity;

  const Ingredient({required this.name, this.quantity});

  String get displayText {
    final q = quantity != null
        ? (quantity! % 1 == 0
              ? quantity!.toInt().toString()
              : quantity.toString())
        : '';
    return '$q  $name'.trim();
  }
}
