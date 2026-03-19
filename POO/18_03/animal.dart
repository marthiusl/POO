  class Animal {
    String nome;
    Animal(this.nome);
  }

  class AnimalTerrestre extends Animal{
    bool ehMamifero;

    AnimalTerrestre(super.nome, this.ehMamifero);

    void correr() {}

    void barulho() {
      print('barulho aleatorio');
    }
  }

  class AnimalMarinho extends Animal{
    bool ehMamifero;

    AnimalMarinho(super.nome, this.ehMamifero);

    void nadar() {}
  }

  class Cachorro extends AnimalTerrestre{
    String _raca;

    Cachorro(super.nome, this.ehMamifero, this._raca);

    void barulho() {
      print('au au au');
    }

    void alterarRaca(String novaRaca) {
      /*if (novaRaca != 'pastor'){
      return;
      } */
     _raca = novaRaca.toUpperCase();
    }

    String raca(){
      return this._raca;
    }
  }

  class Gato extends AnimalTerrestre {
    String raca;

    Gato(super.nome, this.ehMamifero, this._raca);

    void barulho() {
      print('miau miau miau');
    }
  }