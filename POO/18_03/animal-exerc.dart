import 'animal.dart';

void main () {
  
  Cachorro pastor = Cachorro('nome', true, 'dfgsf');
  pastor.barulho();

  Gato gato = Gato ('nome', true, 'raça');
  gato.barulho();

  // pastor._raca = 'xuauaua';
  pastor.alterarRaca('xuauaua');
  print(pastor.raca());
}