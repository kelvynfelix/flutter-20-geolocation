import 'package:geolocator/geolocator.dart';

class Waypoint {
  final String nome;
  final double latitude;
  final double longitude;

  const Waypoint({
    required this.nome,
    required this.latitude,
    required this.longitude,
  });

  /// Distância em linha reta, em metros, da posição atual até este ponto.
  double distanciaPara(double latitudeAtual, double longitudeAtual) {
    return Geolocator.distanceBetween(
      latitudeAtual,
      longitudeAtual,
      latitude,
      longitude,
    );
  }

  /// Azimute geográfico: norte = 0°, leste = 90°, sul = 180°, oeste = 270°.
  double bearingPara(double latitudeAtual, double longitudeAtual) {
    final bearing = Geolocator.bearingBetween(
      latitudeAtual,
      longitudeAtual,
      latitude,
      longitude,
    );
    return (bearing + 360) % 360;
  }
}
