import 'pegawai.dart';
import 'bonus.dart';

class Pegawaitetap extends Pegawai with Bonus {
  double? _tunjangan;

  Pegawaitetap({super.id, super.nama, super.gajipokok, double? tunjangan}) {
    _tunjangan = tunjangan;
  }

  double? get gettunjangan => _tunjangan;

  set settunjangan(double? tunjangan) => _tunjangan = tunjangan;
}
