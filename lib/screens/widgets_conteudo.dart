import 'dart:io';
import 'package:flutter/material.dart';
import 'package:projetuin/widgets/titulo_sessao.dart';

class WidgetsConteudo extends StatelessWidget {
  const WidgetsConteudo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Widgets de conteúdo'),),
        body: ListView( 
          padding: EdgeInsets.all(20),
          children: [TituloSessao(titulo: 'Textos'),
          Text('Texto estizado', 
          style: TextStyle(fontSize: 18, 
          fontWeight: FontWeight.bold, 
           ),),
           Text('Texto com estilo padrão', 
          style: TextStyle(fontSize: 18, 
          fontWeight: FontWeight.bold, 
           ),),
           
          Divider(),
          Text('Imagem', 
          style: TextStyle(fontSize: 20, 
          fontWeight: FontWeight.bold, color: Colors.blue, 
           ),),
          Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 300,
              maxHeight: 300,
              ),
              child: Image.file(
                File("./lib/image/gato triste.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          TituloSessao(titulo: 'Ícone'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Icon(Icons.favorite, color: Colors.red, size:32,),
            Icon(Icons.star, color: Colors.amber, size:32,),
            Icon(Icons.settings, color: Colors.blue, size: 32,),
            ],
          ),

          Divider(),
          TituloSessao(titulo: 'Elevated button'),
          ElevatedButton(onPressed: () {}, child: Text('Clique aqui')),
          
          ]
        ),
    );
  }
}