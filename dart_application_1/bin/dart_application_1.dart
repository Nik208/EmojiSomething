import 'dart:convert';

import 'package:characters/characters.dart';
import 'dart:math';
import 'dart:io';

enum Mood{
  happy,
  excited,
  sad,
  tired,
  angry,
  hungry,
  relaxed,
  overcharged,
}

void main(List<String> arguments) {

  final random = Random();
  String emoji = "N/A";
  String naming = "default";
  int energy = 0;

  print('Как вас зовут, человек? (Предпочтительно на английском)');
  String Uname = stdin.readLineSync() ?? 'N/A';
  print('С новым днём $Uname!');

  Mood mood = Mood.values[random.nextInt(Mood.values.length)];

  switch(mood) {
        case Mood.happy:
          emoji = "\u{1f601}";
          naming = "Счастливое";
          energy = 7;
        break;
        case Mood.excited:
          emoji = "\u{1f61d}";
          naming = "Восторженное!";
          energy = 9;
        break;
        case Mood.sad:
          emoji = "\u{1f61e}";
          naming = "Растроенное..";
          energy = 3;
        break;
        case Mood.tired:
          emoji = "\u{1fae9}";
          naming = "Уставший. . .";
          energy = 0;
        break;
        case Mood.angry:
          emoji = "\u{1f621}";
          naming = "Злой.";
          energy = 6;
        break;
        case Mood.hungry:
          emoji = "\u{1f354}";
          naming = "Голодный";
          energy = 1;
        break;
        case Mood.relaxed:
          emoji = "\u{1f607}";
          naming = "Расслабленный";
          energy = 8;
        break;
        case Mood.overcharged:
          emoji = "\u{2728}";
          naming = "Мотивированный!";
          energy = 10;
        break;
      }

      print('Ваше настроение: $emoji $naming. (Энергия $energy/10)');

      int Rune = emoji.runes.first;
      print("Юникод вашего эмодзи: U+${Rune.toRadixString(16).toUpperCase()}");

      print("Желаете ли вы проанализировать сложные эмодзи? (Y/N)");
      String YN = stdin.readLineSync()?.toUpperCase() ?? "N/A";

      if(YN=="Y"){
        print("Вставте ваш сложный эмодзи:");   // 👨‍👩‍👧‍👦  🧑‍🧒   🧑‍🧑‍🧒- примеры
        String Cemoji = stdin.readLineSync(encoding: utf8) ?? '';

        int SixTbits = Cemoji.length;
        int RuneDecrypt = Cemoji.runes.length;
        int RealSymbols = Cemoji.characters.length;


        print('\nАнализ строки $Cemoji');
        print('16-битные единицы: $SixTbits');
        print('Кодовые точки: $RuneDecrypt');
        print('Реальные символы: $RealSymbols');


        print('\nЮникоды каждого символа:');
        int i=0; 
        for (var rune in Cemoji.runes) {
          String Original = String.fromCharCode(rune);
          i++;
          print('Символ $i: $Original => U+${rune.toRadixString(16).toUpperCase()}');
        }
      }
    print('Увидимся! \u{1f601}');
}
