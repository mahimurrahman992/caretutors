extension PriceFormat on num {
  String get asPrice {
    final parts = toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (match) => '${match[1]},');
    return '\$$whole.${parts[1]}';
  }
}
