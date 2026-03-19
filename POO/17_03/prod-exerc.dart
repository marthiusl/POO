class Produto {
  String nome;
  List<Map<String, dynamic>> ingrediente; //ingrediente, quantidade
  int tempoEmMinutos;
  double valorMaoDeObra;
  int imposto;

  Produto (this.nome, this.ingrediente, this.tempoEmMinutos, this.valorMaoDeObra, this.imposto);

  double calcularCusto(int custoFixo){
    var totalDosIngredientes = 0.0;
    for(var i = 0; i < this.ingrediente.length; i++){
      totalDosIngredientes += this.ingrediente[i]['ingrediente'].valor * this.ingrediente[i]['quantidade'];
    }
    
    var totalMaoDeObra = this.tempoEmMinutos * this.valorMaoDeObra;
    var totalComCustoFixo = 
        ((totalDosIngredientes + totalMaoDeObra) * (custoFixo / 100 + 1));
    print('O total do custo do produto ${this.nome} é: ${totalComCustoFixo.toStringAsFixed(2)}');
    return totalComCustoFixo; 
  }
  
    void calculoVenda(int lucro, double valorDeCusto) {
      var totalComLucro = ((valorDeCusto * lucro) / 100) + valorDeCusto;
      var totalDeVenda = ((totalComLucro * this.imposto) / 100) + totalComLucro;
      print('O valor de venda do produto ${this.nome} é ${totalDeVenda.toStringAsFixed(2)}');
    }
}