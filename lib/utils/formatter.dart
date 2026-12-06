/////////////////// format angka menjadi rupiah lengkap, contoh: 15000000000000000000000000000 -> ???
String formatRupiah(num value) {
  final formatted = value
    .toInt()
    .toString()
    .replaceAllMapped(RegExp(r'(/d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
  return 'Rp$formatted';
}