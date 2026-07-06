import 'package:flutter/material.dart';
import 'tela_home.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmarSenhaController =
      TextEditingController();

  String mensagem = "";
  Color corMensagem = Colors.red;

  void cadastrar() {
    setState(() {
      if (nomeController.text.isEmpty) {
        mensagem = "Digite seu nome";
        corMensagem = Colors.red;
      } else if (emailController.text.isEmpty) {
        mensagem = "Digite seu email";
        corMensagem = Colors.red;
      } else if (!emailController.text.contains("@")) {
        mensagem = "Digite um email válido";
        corMensagem = Colors.red;
      } else if (senhaController.text.isEmpty) {
        mensagem = "Digite sua senha";
        corMensagem = Colors.red;
      } else if (senhaController.text.length < 6) {
        mensagem = "A senha precisa ter pelo menos 6 caracteres";
        corMensagem = Colors.red;
      } else if (confirmarSenhaController.text != senhaController.text) {
        mensagem = "As senhas não são iguais";
        corMensagem = Colors.red;
      } else {
        mensagem = "Cadastro realizado com sucesso!";
        corMensagem = Colors.green;

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const TelaHome(),
            ),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    senhaController.dispose();
    confirmarSenhaController.dispose();
    super.dispose();
  }

  Widget campo({
    required TextEditingController controller,
    required String texto,
    required IconData icone,
    bool senha = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        obscureText: senha,
        decoration: InputDecoration(
          labelText: texto,
          prefixIcon: Icon(icone),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastro"),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black12,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.person_add,
                  size: 90,
                  color: Colors.indigo,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Criar Conta",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                campo(
                  controller: nomeController,
                  texto: "Nome",
                  icone: Icons.person,
                ),

                campo(
                  controller: emailController,
                  texto: "Email",
                  icone: Icons.email,
                ),

                campo(
                  controller: senhaController,
                  texto: "Senha",
                  icone: Icons.lock,
                  senha: true,
                ),

                campo(
                  controller: confirmarSenhaController,
                  texto: "Confirmar Senha",
                  icone: Icons.lock_outline,
                  senha: true,
                ),

                Text(
                  mensagem,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: corMensagem,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: cadastrar,
                    child: const Text("Cadastrar"),
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Voltar para Login"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}