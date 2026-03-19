class Carro {
  String marca;
  String modelo;
  int ano;
  bool estaLigado;
  int velocidade;
  Carro(this.marca, this.modelo, this.ano, this.estaLigado, this.velocidade);

  void ligar(){
    this.estaLigado = true; 
  }
  void desligar(){
    this.estaLigado = false; 
  }
  int acelerar(int aceleracao){
    if(this.estaLigado){
    this.velocidade += aceleracao;
    return this.velocidade;
  } else{
    print('O carro esta desligado, não tem como acelerar');
    return 0;
  }
  }
}