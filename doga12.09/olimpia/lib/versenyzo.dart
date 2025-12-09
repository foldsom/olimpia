class Versenyzo
{
  int _ev;
  String _nev, _orszag, _sportag;
  late int _pont; 

  int get ev => _ev;
  String get nev => _nev;
  String get orszag => _orszag;
  String get sportag => _sportag;
  int get pont => _pont;

  Versenyzo(this._ev, this._nev, this._orszag, this._sportag, int helyezes)
  {
    switch (helyezes)
    {
      case 1:
        _pont = 7;
        break;
      case 2:
        _pont = 5;
        break;
      case 3:
        _pont = 4;
        break;
      default:
        _pont = 0;
        break;
    }
  }

  int helyezes()
  {
    switch (_pont)
    {
      case 7:
        return 1;
      case 5:
        return 2;
      case 4:
        return 3;
      default:
        return 0;
    }
  }
}
