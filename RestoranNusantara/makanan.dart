import 'menu.dart';
import 'diskon.dart';

class Makanan extends Menu with Diskon {
  int? _tingkatpedas;

  Makanan({super.id, super.nama, super.harga, int? tingkatpedas}) {
    _tingkatpedas = tingkatpedas;
  }

  int? get gettingkatpedas => _tingkatpedas;

  set settingkatpedas(int? tingkatpedas) => _tingkatpedas = tingkatpedas;
}
