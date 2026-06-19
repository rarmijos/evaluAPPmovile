import 'package:flutter/material.dart';

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Energia Cinetica"),),
      body: Column(children: [
        Text(""),
        Text("Calcular la Energia Cinetica", style: TextStyle(fontSize: 20),),
        Text(""),
        inputMasa(),
        inputVelocidad(),
        btnCalcular(context)
      ],),
    );
  }
}

TextEditingController masa = TextEditingController();

Widget inputMasa(){
  return(TextField(
      controller: masa,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: Text("Ingresar Masa", style: TextStyle(fontSize: 20),)
      ),
    )
  );
}

TextEditingController velocidad = TextEditingController();
Widget inputVelocidad(){
  return(TextField(
      controller: velocidad,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        label: Text("Ingresar Velocidad", style: TextStyle(fontSize: 20),)
      ),
    )
  );
}

Widget btnCalcular(context){
  return(
    ElevatedButton(
      onPressed: ()=>mensaje(context),
      child: Text("Calcular"),
    )
  );
}

double calcularCinetica(context){
  double m = double.parse(masa.text);
  double v = double.parse(velocidad.text);

  if(v == 0){
    mensaje2(context);
    return 0;
  }else{
    double Ec = 0.5 * m * v * v;
    return Ec;
  }
}

void mensaje(context){
  double resultado = calcularCinetica(context);

  if(resultado != 0){
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("El resultado es"),
        content: Text("La energia cinetica es $resultado"),
      ),
    );
  }
}

void mensaje2(context){
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("El resultado es"),
      content: Text("Cuerpo en reposo"),
    ),
  );
}
