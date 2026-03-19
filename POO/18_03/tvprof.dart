class Televisao {
  bool estaLigada = false; /*se eu já começa com o = [] todas as extensões vai começa */
  int canal = 10;
  int volume = 30;

  Televisao();

  void power(){
    if(estaLigada){
      estaLigada = false;
    } else{
      estaLigada = true;
    }
    }

    void alterarCanal(int canalNovo){
      if(estaLigada){
        if(canalNovo > 0 && canalNovo <= 999){
          this.canal = canalNovo;
        } else {
          print('canal invalido');
        }
      }
    }

    void aumentarVolume(){
      if(estaLigada) {
        if(this.volume < 99) {
          this.volume++;
        } else {
          print('volume maximo');
        }
      }
    }

    void diminuirVolume(){
      if(estaLigada) {
        if(this.volume < 0) {
          this.volume--;
        } else {
          print('volume minimo');
        }
      }
    }

    void mostrarInfos(){
      print('Tv esta ligada? ${this.estaLigada}');
      if(estaLigada) {
        print('Volume da Tv é ${this.volume}');
        print('Tv esta no canal ${this.canal}');
      }
      print('-------');
    }
}