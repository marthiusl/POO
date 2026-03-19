import 'prod-exerc.dart';

class Local{
  String setor;
  int fileira;
  int estante;
  bool estaFechado;
  int minutosFechado;

  Local(this.setor, this.fileira, this.estante, this.estaFechado, this.minutosFechado);

  void fecharLocal(int minutos) {
    this.estante = true;
    this.minutosFechado = minutos;
  }

  void abrirLocal() {
    this.estaFechado = false;
    this.minutosFechado = 0;
  }

  List<Produto> verificarQuantidadeDoSetor(List<Produto> todosProdutos){
    List<Produto> produtosDoLocal = [];
    for (var i = 0; i < todosProdutos.length; i++) {
      if(todosProdutos[i].local.setor == this.setor){
        produtosDoLocal.add(todosProdutos[i]);
      }
    }
    return produtosDoLocal;
  }

  bool possoBuscarProduto(Produto p) {
    if(this.estaFechado || p.quantidade <= 0){
      return false;
    } else {
      return true;
    }
  }
}