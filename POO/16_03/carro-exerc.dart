import 'carro.dart';

void main(){
  Carro carroFiat = Carro('fiat', 'uno', 2008, false,0);
  Carro carroVw = Carro('vw', 'gol', 2008, false,0);
  String nome ='marthius';
  print(nome);
  print(carroFiat.modelo);
  print('O carro ${carroFiat.modelo} esta ligado? ${carroFiat.estaLigado}');
  carroFiat.ligar();
  print('O carro ${carroFiat.modelo} esta ligado? ${carroFiat.estaLigado}');
  print('Velocidade do carro: ${carroFiat.velocidade}');
  carroFiat.acelerar(50);
  print('Velocidade do carro: ${carroFiat.velocidade}');
  carroFiat.desligar();
  print('O carro ${carroFiat.modelo} esta ligado? ${carroFiat.estaLigado}');
  print('Velocidade do carro: ${carroFiat.velocidade}');
  carroFiat.acelerar(100);
}