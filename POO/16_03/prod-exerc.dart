import 'local-exerc.dart';

class Produto {
  String nome;
  Local local;
  int quantidade;

  Produto(this.nome, this.local, this.quantidade);

  void entrada(int addQuantidade) {
    this.quantidade += addQuantidade;
  }

  void saida(int retirarQuantidade) {
    if(this.quantidade < retirarQuantidade) {
      print('Produto sem estoque para essa quantidade');
    }else {
      this.quantidade -= retirarQuantidade;
    }
  }

  void transferirDeLocal(Local novoLocal) {
    this.local = novoLocal;
  }

  void mostrarInfos(){
    print(this.nome);
    print('Estoque: ${this.quantidade}');
    print('Setor: ${this.local.setor}');
    print('Fileira: ${this.local.fileira}');
    print('Estante: ${this.local.estante}');
  }
}