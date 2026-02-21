import 'dart:io';

class RomanConverter {
  // Convertir nombre arabe en romain
  static String arabicToRoman(int number) {
    if (number <= 0 || number > 3999) {
      throw ArgumentError("Le nombre doit être entre 1 et 3999.");
    }

    final Map<int, String> romanMap = {
      1000: 'M',
      900: 'CM',
      500: 'D',
      400: 'CD',
      100: 'C',
      90: 'XC',
      50: 'L',
      40: 'XL',
      10: 'X',
      9: 'IX',
      5: 'V',
      4: 'IV',
      1: 'I',
    };

    String result = '';

    romanMap.forEach((value, symbol) {
      while (number >= value) {
        result += symbol;
        number -= value;
      }
    });

    return result;
  }

  // Convertir nombre romain en arabe
  static int romanToArabic(String roman) {
    if (roman.isEmpty) {
      throw ArgumentError("La chaîne ne peut pas être vide.");
    }

    final Map<String, int> romanMap = {
      'M': 1000,
      'D': 500,
      'C': 100,
      'L': 50,
      'X': 10,
      'V': 5,
      'I': 1,
    };

    int total = 0;
    int prevValue = 0;

    for (int i = roman.length - 1; i >= 0; i--) {
      String char = roman[i].toUpperCase();
      int value = romanMap[char] ?? 0;

      if (value < prevValue) {
        total -= value;
      } else {
        total += value;
      }

      prevValue = value;
    }

    return total;
  }
}

void main() {
  print("=== Convertisseur Arabe ↔ Romain ===");
  print("1. Arabe vers Romain");
  print("2. Romain vers Arabe");
  stdout.write("Choisissez une option (1 ou 2) : ");

  String? choice = stdin.readLineSync();

  if (choice == '1') {
    stdout.write("Entrez un nombre arabe (1-3999) : ");
    String? input = stdin.readLineSync();
    int? number = int.tryParse(input ?? '');

    if (number != null) {
      try {
        String roman = RomanConverter.arabicToRoman(number);
        print("Résultat : $roman");
      } catch (e) {
        print("Erreur : $e");
      }
    } else {
      print("Entrée invalide.");
    }
  } 
  else if (choice == '2') {
    stdout.write("Entrez un nombre romain : ");
    String? roman = stdin.readLineSync();

    if (roman != null && roman.isNotEmpty) {
      try {
        int number = RomanConverter.romanToArabic(roman);
        print("Résultat : $number");
      } catch (e) {
        print("Erreur : $e");
      }
    } else {
      print("Entrée invalide.");
    }
  } 
  else {
    print("Option invalide.");
  }
}