import 'package:flutter_test/flutter_test.dart';
import 'package:testing_flutter/kalkulator.dart';

void main() {
  // Group untuk mengelompokkan test yang berkaitan
  group('Kalkulator', () {
    late Kalkulator kalkulator;

    setUp(() {
      // Dijalankan sebelum setiap test
      kalkulator = Kalkulator();
    });

    test('tambah dua bilangan positif', () {
      expect(kalkulator.tambah(2, 3), 5);
    });

    test('tambah dengan nol', () {
      expect(kalkulator.tambah(5, 0), 5);
    });

    test('kurang menghasilkan negatif', () {
      expect(kalkulator.kurang(3, 10), -7);
    });

    test('bagi normal', () {
      expect(kalkulator.bagi(10, 2), 5.0);
    });

    test('bagi nol harus throw ArgumentError', () {
      expect(() => kalkulator.bagi(10, 0), throwsArgumentError);
    });
  });
}