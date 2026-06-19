import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Pagina3 extends StatelessWidget {
  const Pagina3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pagina3")),
      body: Column(
        children: [
          Text("Lista musica"),
          Flexible(child: listaApi()),
        ],
      ),
    );
  }
}

Future<List> leer() async {
  final response = await http.get(
    Uri.parse("https://jritsqmet.github.io/web-api/assets/json/musica2.json"),
  );

  final data = json.decode(response.body);
  return data["musica"];
}

Widget listaApi() {
  return FutureBuilder(
    future: leer(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            return Card(
              child: ListTile(
                title: Text("${item['title']}"),
                subtitle: Text(
                  "${item['artist']['name']} - ${item['artist']['genre']}\n"
                  "Subgeneros: ${item['artist']['subgenres'].join(", ")}\n"
                  "Año: ${item['year']} - Album: ${item['album']['title']}",
                ),
                leading: Image.network(item['media']['cover_image']),
                trailing: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.table_bar),
                ),

                onTap: () => showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("${item['title']}"),
                    content: Text(
                      "Artista: ${item['artist']['name']}\n"
                      "Genero: ${item['artist']['genre']}\n"
                      "Subgeneros: ${item['artist']['subgenres'].join(", ")}\n"
                      "Año: ${item['year']}\n"
                      "Album: ${item['album']['title']}",
                    ),
                  ),
                ),
              ),
            );
          },
        );
      } else {
        return Text("NO HAY TEXTO", style: TextStyle(fontSize: 40));
      }
    },
  );
}
