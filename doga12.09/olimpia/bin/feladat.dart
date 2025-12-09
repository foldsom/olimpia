import "dart:io";
import "package:olimpia/versenyzo.dart";
import "package:darq/darq.dart";

class Feladat
{
  List<Versenyzo> adatok = [];

  Feladat()
  {
    File f = File("olimpia.txt");
    if (!f.existsSync())
    {
      print("Hiba: az olimpia.txt állomány nem található!");
      return;
    }

    List<String> lines = f.readAsLinesSync();

    for (int i = 1; i < lines.length; i++)
    {
      String line = lines[i].trim();
      if (line.isEmpty) continue;

      List<String> t = line.split(";");
      if (t.length < 5) continue;

      int ev = int.parse(t[0]);
      String nev = t[1];
      String orszag = t[2];
      String sportag = t[3];
      int helyezes = int.parse(t[4]);

      adatok.add(Versenyzo(ev, nev, orszag, sportag, helyezes));
    }
  }

  // 3. feladat
  void feladat3()
  {
    print("3. feladat: összes adat + magyar versenyzők aránya");

    int osszes = adatok.length;
    int magyarDb = adatok.where((v) => v.orszag == "HUN").length;

    print("   Összes versenyző: $osszes");
    print("   Magyar versenyzők: $magyarDb");
    print("   Arány: ${(magyarDb / osszes * 100).toStringAsFixed(2)}%");
  }

  // 4. feladat
  void feladat4()
  {
    print("\n4. feladat: USA átlagpontszáma");

    var usa = adatok.where((v) => v.orszag == "USA").toList();

    if (usa.isEmpty)
    {
      print("   Nincs USA versenyző.");
      return;
    }

    int osszpont = usa.map((v) => v.pont).sum();
    double atlag = osszpont / usa.length;

    print("   Átlagpontszám: ${atlag.toStringAsFixed(2)}");
  }

  // 5. feladat
  void feladat5()
  {
    print("\n5. feladat: legutolsó év indulói");

    int legutsoEv = adatok.map((v) => v.ev).max();

    print("   Legutolsó év: $legutsoEv");
    print("   Versenyzők ebben az évben:");

    adatok.where((v) => v.ev == legutsoEv).forEach((v)
    {
      print("   ${v.nev} - ${v.sportag}");
    });
  }

  // 6. feladat
  void feladat6()
  {
    print("\n6. feladat: sportágrészlet alapján");

    stdout.write("   Adj meg egy sportágrészletet: ");
    String? reszlet = stdin.readLineSync();

    if (reszlet == null || reszlet.isEmpty)
    {
      print("   Nincs bemenet.");
      return;
    }

    int db = adatok
      .where((v) => v.sportag.toLowerCase().contains(reszlet.toLowerCase()))
      .length;

    print("   Indulók száma: $db");
  }

  // 7. feladat
  void feladat7()
  {
    print("\n7. feladat: helyezés() függvény bemutatása");

    adatok.take(5).forEach((v)
    {
      print("   ${v.nev}: pont=${v.pont}, helyezés=${v.helyezes()}");
    });
  }

  // 8. feladat
  void feladat8()
  {
    print("\n8. feladat: hun.txt létrehozása");

    var magyarok = adatok.where((v) => v.orszag == "HUN").toList();

    List<String> sorok = magyarok
        .map((v) => "${v.ev};${v.nev};${v.sportag};${v.pont}")
        .toList();

    sorok.add("Összes magyar: ${magyarok.length}");

    File("hun.txt").writeAsStringSync(sorok.join("\n"));

    print("   hun.txt elkészült.");
  }

  // 9. feladat
  void feladat9()
  {
    print("\n9. feladat: országok összpontszáma, rendezve");

    Map<String, int> orszagPont = {};

    for (var v in adatok)
    {
      orszagPont[v.orszag] = (orszagPont[v.orszag] ?? 0) + v.pont;
    }

    var lista = orszagPont.entries.toList()
      ..sort((a, b)
      {
        if (b.value != a.value) return b.value - a.value;
        return a.key.compareTo(b.key);
      });

    print("   Helyezések:");

    int elozoPont = -1;
    int hely = 0;
    int sorszam = 0;

    for (var e in lista)
    {
      sorszam++;
      if (e.value != elozoPont)
      {
        hely = sorszam;
      }

      print("   $hely. ${e.key}: ${e.value} pont");

      elozoPont = e.value;
    }
  }

  // 10. feladat
  void feladat10()
  {
    print("\n10. feladat: HUN első és utolsó év pontkülönbsége");

    var magyar = adatok.where((v) => v.orszag == "HUN").toList();

    if (magyar.isEmpty)
    {
      print("   Nincs magyar adat.");
      return;
    }

    int elsoEv = magyar.map((v) => v.ev).min();
    int utolsoEv = magyar.map((v) => v.ev).max();

    int elsoPont = magyar
        .where((v) => v.ev == elsoEv)
        .map((v) => v.pont)
        .sum();

    int utolsoPont = magyar
        .where((v) => v.ev == utolsoEv)
        .map((v) => v.pont)
        .sum();

    int kulonbseg = utolsoPont - elsoPont;

    print("   Különbség: $kulonbseg pont");
  }
}
