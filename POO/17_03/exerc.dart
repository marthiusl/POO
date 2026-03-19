/*Um aplicativo para calcular preço de custo de produtos alimenticios.
-o produto tem um a lista de ingrediente base: ingrediente tem valor por 
peso ou quantidade.
-tempo de preparo em minutos
-valor da mão de obra por tempo em minutos
-% adicional d custo fixos sobre o valor de custo do produto
-% imposto sobre o preço final (preço de venda) do produto
-% de lucro desejado
-valor total de custo
 -valor total de venda*/

import 'ingrediente-exerc.dart';
import 'prod-exerc.dart';

void main(){
  Ingrediente fatiaDeQueijo =Ingrediente('fatiaDeQueijo', 0.87);
  Ingrediente farinha =Ingrediente('farinha', 0.52);
  Ingrediente pao =Ingrediente('pao', 1.87);
  Ingrediente carne =Ingrediente('carne', 6.00);

  Produto hamburger = Produto(
    'hamburger',
    [
      {'ingrediente': fatiaDeQueijo, 'quantidade': 3},
      {'ingrediente': pao, 'quantidade': 1},
      {'ingrediente': carne, 'quantidade': 2},
    ],
    10,
    0.85,
    15,
  );

  Produto pizza = Produto(
    'pizza',
    [
      {'ingrediente': fatiaDeQueijo, 'quantidade': 33},
      {'ingrediente': farinha, 'quantidade': 3},
    ],
    30,
    0.85,
    19,
  );

  var totalCustoHamburger = hamburger.calcularCusto(7);
  hamburger.calculoVenda(48, totalCustoHamburger);

  var totalCustoPizza = pizza.calcularCusto(7);
  pizza.calculoVenda(48, totalCustoPizza);
}