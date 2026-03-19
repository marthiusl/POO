/*Criar um objeto televisão que tem os atributos estaLigado, 
canal,ligar/desligar - mudarCanal - aumentar/diminuir volume */

import 'tv.dart';

void main(){

  Tv globo = Tv(true, 50, 30);
  Tv sbt = Tv(false, 25, 30);

  globo.ligar();

  globo.mudarVolume(40);

  globo.mudarCanal(23);

  globo.mudarCanal(17);

  globo.desligar();

  sbt.ligar();

}