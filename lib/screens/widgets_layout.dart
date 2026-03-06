import 'package:flutter/material.dart';
import 'package:projetuin/widgets/titulo_sessao.dart';

class WidgetsLayout extends StatelessWidget {
  const WidgetsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('widgets de Layout')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TituloSessao(titulo: 'Padding'),
          Container(
            color: const Color.fromARGB(255, 152, 255, 138),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Texto com padding interno de 20px'),
            ),
          ),
          Divider(),
          TituloSessao(titulo: 'Align'),
          Container(
            height: 80,
            color: const Color.fromARGB(255, 198, 229, 255),
            alignment: Alignment.topCenter,
            child: Text('Alinhamento de texto'),
          ),
          Divider(),
          TituloSessao(titulo: 'Center'),
          Container(
            height: 80,
            color: const Color.fromARGB(255, 33, 255, 100),
            child: Center(child: Text('Alinhamento de texto')),
          ),
          Divider(),
          TituloSessao(titulo: 'SizeBox'),
          Column(
            children: [
              Text('Texto acima'),
              SizedBox(height: 20),
              Text('Texto abaixo'),
            ],
          ),
          Divider(),
          TituloSessao(titulo: 'Expanded e Flexible (em Column)'),
          Container(
            height: 200,
            color: Colors.amberAccent,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.red,
                    child: Center(child: Text('Expanded')),
                  ),
                ),
                Flexible(
                  flex: 1,
                  child: Container(
                    color: Colors.green,
                    child: Text('Flexible (Flex(1))'),
                  ),
                ),
              ],
            ),
          ),

          Divider(),
          TituloSessao(titulo: 'Expanded e Flexible (Row)'),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  color: Colors.red,
                  child: Center(child: Text('Expanded')),
                ),
              ),
              Flexible(
                flex: 2,
                child: Container(
                  height: 50,
                  color: Colors.green,
                  child: Center(child: Text('Flexible flex 2')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
