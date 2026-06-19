import 'package:flutter/material.dart';

class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calcular Peso"),),
      body: Column(children: [
        Text(""),
        Text("Calcular proteina", style: TextStyle(fontSize: 20),),
        Text(""),
        inputPeso(),
        inputEjercicio(),
        btnCalcular(context),
        ],
      ),
    );
  }
}

TextEditingController peso = TextEditingController();
Widget inputPeso(){
  return(TextField(
    controller: peso,
    keyboardType: TextInputType.numberWithOptions(),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Ingresar Peso"),
    ),
  ));
}

TextEditingController ejercicio = TextEditingController();
Widget inputEjercicio(){
  return(TextField(
    controller: ejercicio,
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Hace ejercicio (si/no)"),
    ),
  ));
}

Widget btnCalcular(context){
  return(ElevatedButton(
    onPressed: ()=>mensaje(context),
    child: Text("Calcular"),
  ));
}

double calcularProteina(){
  double p = double.parse(peso.text);
  String ejer = ejercicio.text;

  double proteina;

  if(ejer.toLowerCase() == "si"){
    proteina = p * 1.6;
  }else{
    proteina = p * 0.8;
  }

  return proteina;
}

void mensaje(context){
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Resultado"),
      content: Text("Debe consumir ${calcularProteina()} gramos de proteina"),
    ),
  );
}