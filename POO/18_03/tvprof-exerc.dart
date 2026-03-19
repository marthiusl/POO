import 'tvprof.dart';

void main() {
  Televisao tv = Televisao();
  tv.mostrarInfos();
  tv.power();
  tv.alterarCanal(55);
  tv.mostrarInfos();
}