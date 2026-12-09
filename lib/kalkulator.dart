class Kalkulator {
  int tambah(int a, int b) => a + b;
  int kurang(int a, int b) => a - b;
  double bagi(int a, int b) {
    if (b == 0) throw ArgumentError('Pembagi tidak boleh nol');
    return a / b;
  }
}