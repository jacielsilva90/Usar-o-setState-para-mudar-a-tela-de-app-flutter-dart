import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {//StatelessWidget é classe pai 
  const MyApp({super.key});
  @override //sobrecrita do metodo build() de statelesswidget
  Widget build(BuildContext context) { //constroi o widget materialapp
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'meu app Flutter', 
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'minha Flutter Home'),

    );
  }
}
class MyHomePage extends StatefulWidget { //StatefulWidget é classe pai 
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState(); //cria a classe _myhomepagestate()
}

//classe statefulwidget,
//variaveis de contole,
//setstate numa função,
//funçao num buttao,
class _MyHomePageState extends State<MyHomePage> {
  // Variáveis representando diferentes estados
  int _contador = 0;
  bool _isLoading = false;
  final String _nome = "Flutter";
  void _alterarEstado() {
    setState(() {
      _nome; //pode ser alterado
      _contador++;
      _isLoading = !_isLoading;
    });
  }
  @override //sobrescreve build() da claasse pai
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,        
        title: const Text('Home'), //(widget.title),
        //centralizar title: centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(_nome),
            Text(''),
            Text('$_contador'),
            Text(''),
            Text('Ta carregando: $_isLoading'),
            Text(''),
            ElevatedButton(
              onPressed: _alterarEstado, 
              child: Text('Click'),
            ),

            /*poderia ser:
            ElevatedButton(
              child:Text('click'),
              onPressed:(){
                setState(() {
                  _nome;
                  _contador++;
                  _isLoading=!_isLoading;
                });
              }
            ),
            */


          ],
        ),
      ),
    );
  }
}
