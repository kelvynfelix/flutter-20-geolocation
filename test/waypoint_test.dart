import 'package:flutter_test/flutter_test.dart';
import 'package:kgps_locator/models/waypoint.dart';

void main() {
  test('distância é zero para coordenadas coincidentes', () {
    const ponto = Waypoint(nome: 'Origem', latitude: 0, longitude: 0);
    expect(ponto.distanciaPara(0, 0), closeTo(0, 0.001));
  });

  test('um grau de longitude no equador corresponde a cerca de 111 km', () {
    const ponto = Waypoint(nome: 'Leste', latitude: 0, longitude: 1);
    expect(ponto.distanciaPara(0, 0), closeTo(111195, 100));
    expect(ponto.bearingPara(0, 0), closeTo(90, 0.001));
  });

  test('azimute parte da posição atual e normaliza as quatro direções', () {
    const norte = Waypoint(nome: 'N', latitude: 1, longitude: 0);
    const sul = Waypoint(nome: 'S', latitude: -1, longitude: 0);
    const oeste = Waypoint(nome: 'O', latitude: 0, longitude: -1);
    expect(norte.bearingPara(0, 0), closeTo(0, 0.001));
    expect(sul.bearingPara(0, 0), closeTo(180, 0.001));
    expect(oeste.bearingPara(0, 0), closeTo(270, 0.001));
    expect(oeste.distanciaPara(0, 0), closeTo(111195, 100));
  });
}
