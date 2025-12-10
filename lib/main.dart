import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const CozinharteApp());
}

class CozinharteApp extends StatelessWidget {
  const CozinharteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final Color verdeEscuro = const Color(0xFF0D5C3D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // ÍCONE GARFO E FACA
              FaIcon(FontAwesomeIcons.utensils, size: 70, color: verdeEscuro),

              const SizedBox(height: 20),

              // TEXTO COZINH[AR-TE]
              Text(
                'COZINH[AR-TE]',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: verdeEscuro,
                ),
              ),

              const SizedBox(height: 40),

              // CAMPO NOME
              TextField(
                decoration: InputDecoration(
                  labelText: "Nome",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // CAMPO SENHA
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Senha",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // BOTÃO ENTRAR
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: verdeEscuro,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Navegação futura para servico_cliente ou servico_adm
                  },
                  child: const Text(
                    "Entrar",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // LINK CADASTRAR USUÁRIO
              GestureDetector(
                onTap: () {
                  // Navegação para cadastro_usuario
                },
                child: Text(
                  "Cadastrar usuário",
                  style: TextStyle(
                    color: verdeEscuro,
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // LINK ESQUECI A SENHA
              GestureDetector(
                onTap: () {
                  // Recuperar senha
                },
                child: Text(
                  "Esqueci a senha",
                  style: TextStyle(
                    color: verdeEscuro,
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
