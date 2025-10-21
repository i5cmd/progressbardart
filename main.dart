import 'dart:io';
import 'package:ansicolor/ansicolor.dart';

void createProgressBar(int x, int y, int pz) {
  AnsiPen cyan = AnsiPen()..cyan(bold: false);
  int pBar = pz;

  int p = ((x / y) * pBar).floor();
  double rp = ((x / y) * 1000).floor() / 10;

  stdout.write("⌠ ");
  for (var i = 0; i < pBar; i++) {
    if (i < p) {
      stdout.write(cyan("█"));
    }
    else {
      stdout.write("░");
    }
  }
  stdout.write(" ⌡ ${rp}%");
}

void main() {
  int whole = 464;
  int used = 0;

  int progressBarLength = 20;

  for (var i = 0; i < whole; i++) {
    used++;
    stdout.write('\r');
    createProgressBar(used, whole, progressBarLength);
    sleep(Duration(milliseconds: 100));
  }
}