import 'package:exercicio3/pagina_menu.dart';
import 'package:exercicio3/utilizador.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PaginaLogin extends StatefulWidget {
  const PaginaLogin({super.key});

  State<PaginaLogin> createState() => _PaginaLoginState();
}

class _PaginaLoginState extends State<PaginaLogin> {
  TextEditingController user = TextEditingController();
  TextEditingController pass = TextEditingController();
  Utilizador utilizador = Utilizador();
  String erro = '';

  void login() {
    String u = user.text;
    String p = pass.text;

    bool credencial = utilizador.autenticar(u, p);
    if(credencial) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(
          builder: (context) => const PaginaMenu()),
      );
    } else {
      setState(() {
        erro = 'User ou senha incorrectos, tente novamente!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.restaurant_menu, size: 80, color: Colors.deepOrange),
              const SizedBox(height: 16),
              const Text(
                'Restaurante',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.deepOrange),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: user,
                decoration: const InputDecoration(
                  labelText: 'Utilizador',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: pass,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                erro,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Entrar', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

