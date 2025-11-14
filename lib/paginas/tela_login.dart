import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projetosenaiprova/db/UserDAO.dart';
import 'package:projetosenaiprova/paginas/tela_home.dart';

class TelaLogin extends StatelessWidget{
  TelaLogin({super.key});
  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(padding: EdgeInsets.all(24),
      child: Center( child: Container(
        padding: EdgeInsets.all(30),
        color: Colors.white70,
        width: MediaQuery.of(context).size.width*0.5,
        child: Center(
          child: Column(
            children: [
              const Text('Seja bem vindo', style: TextStyle(fontSize: 20),),
              TextField(decoration: const InputDecoration(labelText: 'Digite seu nome de usuario aqui...'),
              controller: usuarioController,),
              TextField(decoration: const InputDecoration(labelText: 'Digite sua senha aqui...'), controller: senhaController,),
              SizedBox(height: 20,),
              Divider(height: 3, thickness: 2, color: Colors.blueGrey,),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: () async{
                final sucess = await UserDAO.autenticar(usuarioController.text, senhaController.text);
                if(sucess){
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => TelaHome()));
                } else{
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Usuario ou senha digitado errado', style: TextStyle(color: Colors.red),))
                  );
                }
              }, child: Text('Entrar')),
            ],
          ),
        ),
        ),
      ),
      ),
    );
  }
}