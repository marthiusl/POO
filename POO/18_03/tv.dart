class Tv {
  bool estaLigado;
  int canal;
  int volume;

  Tv (this.estaLigado, this.canal, this.volume);

    void ligar(){
    this.estaLigado = true; 
  }
  void desligar(){
    this.estaLigado = false; 
  }

  void mudarCanal(int novoCanal) {
    
    if(this.estaLigado){

    canal = novoCanal;
    if(novoCanal <= 100 && novoCanal >= 0) {
      print('canal');
    } else {
      print('invalido');
    }
    } 
  }

  void mudarVolume(int novoVolume) {
     
     volume = novoVolume;
     
     if(novoVolume >= 0 && novoVolume <= 100) {
      print('volume');
    } else {
      print('invalido');
    }

     if(novoVolume > volume) {
      print('aumentar volume');
     } else {
      print('diminuir volume');
     }
    }
}


