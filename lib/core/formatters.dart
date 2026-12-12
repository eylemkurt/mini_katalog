/// Fiyatı para birimi simgesiyle yazar (ek paket kullanmadan).
///
/// Örnekler: `formatPrice(1599)` → `$1.599`, `formatPrice(99.5)` → `$99,50`
String formatPrice(double value, [String currency = 'USD']) {
  const symbols = {'USD': r'$', 'EUR': '€', 'TRY': '₺'};
  final symbol = symbols[currency] ?? '$currency ';

  final parts = value.toStringAsFixed(2).split('.');
  final whole = parts[0];
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buffer.write('.');
    buffer.write(whole[i]);
  }
  final decimals = parts[1] == '00' ? '' : ',${parts[1]}';
  return '$symbol$buffer$decimals';
}
