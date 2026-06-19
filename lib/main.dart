import 'package:evaluacion_01/screens/Pagina1.dart';
import 'package:evaluacion_01/screens/Pagina2.dart';
import 'package:evaluacion_01/screens/Pagina3.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NavegadorDrawer());
}

class NavegadorDrawer extends StatelessWidget {
  const NavegadorDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Cuerpo());
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Drawer"),
        actions: [
          IconButton.filled(
            onPressed: () => showDialog(
              context: context,
              builder: (context) => AlertDialog(
                content: Text(
                  "Ejercicios de Programación\nProgramador: Roy Armijos\nCarrera: Desarrollo de Software",
                ),
              ),
            ),
            icon: Icon(Icons.accessible_forward_sharp),
          ),
        ],
      ),
      body: Center(child: Text("MAIN", style: TextStyle(fontSize: 30))),
      drawer: Drawer(
        child: ListView(
          children: [

            ListTile(
              leading: Icon(Icons.mark_chat_unread_sharp),
              title: Text("Energia Cinetica"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Pagina1()),
              ),
            ),

            ListTile(
              leading: Icon(Icons.anchor_rounded),
              title: Text("Calcular Peso"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Pagina2()),
              ),
            ),

            ListTile(
              leading: Icon(Icons.list),
              title: Text("Lista Desplegable"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Pagina3()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
