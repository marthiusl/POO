/*Um dono de armazem esta precisando de um sistema pra gerencia 
seus estoques, ele precisa cadastrar seus produtos com nome, 
cor, local e determinando por setor, fileira e estante */

import 'local-exerc.dart';
import 'prod-exerc.dart';

void main(){
  Local local01 = Local('setor01', 1, 2, false, 0);
  Local local02 = Local('setor02', 10, 5, false, 0);
  Local local03 = Local('setor03', 5, 22, false, 0);
  Produto celular = Produto('iphone', local01, 30);
  Produto tv = Produto('smart', local01, 10);
  Produto biscoito = Produto('piraque', local02, 300);
  Produto agua = Produto('minalba', local03, 3000);

  celular.mostrarInfos();
  print('-----------');
  tv.mostrarInfos();
  print('-----------');

  celular.transferirDeLocal(local03);
  celular.saida(100);
  celular.saida(30);
  celular.mostrarInfos();
  print(celular.local.possoBuscarProduto(celular));

  print('-----------');
  celular.entrada(1000);
  var lista = local03.verificarQuantidadeDoSetor([celular, tv, biscoito, agua]);
  for (var i = 0; i < lista.length; i++) {
    print('O protudo ${lista[i].nome} tem ${lista[i].quantidade} quantidade nesse setor');
  }
}
