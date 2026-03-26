import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key,});

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundImage: AssetImage('assets/img/tiagold.jpg'),
            radius: 60,
          ),
          Text('Olimpio Carvalho',
            style: TextStyle(
              fontFamily: 'Pacifico',
              color: Colors.white,
              fontSize: 40,
            ),
          ),
          Text('FLUTTER DEVELOPER',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              letterSpacing: 2.5,
            ),
          ),
          Divider(
            indent: 110,
            endIndent: 110,
          ),
          Contato(texto: '+55 86 995440892', icone: Icons.phone),
          Contato(texto: 'olimpioandrade@aluno.uespi.br', icone: Icons.mail)
        ],
      ),
    );
  }
}

 
class Contato extends StatelessWidget {
  final String texto;
  final IconData icone;

  const Contato({required this.texto, required this.icone, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Icon(
            icone,
            color: Colors.teal,
          ),
          Spacer(flex:2),
          Text(
            texto,
            style: TextStyle(
              color: Colors.teal,
              fontSize: 15,
            ),
          ),
          Spacer(flex: 2,)
        ],
      ),
    );
  }
}
