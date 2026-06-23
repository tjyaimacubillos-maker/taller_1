class Persona {
  int _id;
  String _nombre;
  double _peso;
  double _estatura;

  
  Persona(this._id,this._nombre,peso,estatura) : _peso = 0, _estatura = 0{
    this.peso = peso;
    this.estatura = estatura;

  }
  int get id => _id;
  String get nombre => _nombre.toUpperCase();
  double get peso => _peso;
  double get estatura => _estatura;

  set id( int valor) {
    _id = valor;
  }
  set nombre(String valor) {
    _nombre = valor;
  }
  set peso(double valor) {
    if (valor >= 50 && valor <= 100) {
      _peso = valor;
    }else {
      print("Peso no permitido");
  }
}

 set estatura(double valor) {
    if (valor >= 1.60 && valor <= 2.0) {
      _estatura = valor;
    } else {
      print("Estatura no permitida");
  
  }
 }

 void mostrar() {
  print("id...... : $id");
  print("nombre.. : $nombre");
  print("peso.... : $peso");
  print("estatura : $estatura");
  print("I. M. C..: ${imc()}");
 }

 String imc() {
  double indice = peso / (estatura * estatura);

  return indice < 18.5
      ? "bajo peso"
      : indice < 24.9
      ? "Peso normal"
      : indice < 29.9
      ? "sobre peso"
      : indice < 34.9
      ? "obesidad clase 1"
      : indice < 39.9
      ? "obesidad clase 2"
      : "obesidad clase 3";
  }
 }