import 'package:material_ui/material_ui.dart';

// materiel é uma biblioteca de estilização

String email = "";
String senha = "";

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
// Há a boa prática de colocar um _underline para criação de um estado
// Eu crio esse estado e informo que é uma função (are a function), passando o construtor
}

class _LoginPageState extends State<LoginPage> {
  // Crio outra classe que vai extender um State e esse state recebe LoginPage como padrão de parâmetro
  @override
  Widget build(BuildContext context) {
    // Crio o Widget primário, que receberá todos os outros Widgets
    return Scaffold(
      // O retorno é feito sobre o Material, ou seja um Widget da biblioteca de Material
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  // TextField é um input de texto
                  onChanged: (text) {
                    // onChanged é uma função que vai ser ativada quando eu alterar esse campo
                    email = text;
                  },
                  keyboardType: TextInputType.emailAddress,
                  // Esse keyboardType "sobe" o teclado com padrão de digitação de e-mail
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText:
                    'Email', // é o texto que aparecerá no campo "email"
                    // nesse InputDecoration uso 2 estilizações, para desenhar uma borda ao redor do
                    // campo, e deixar marcado a caixa quando ela estiver selecionada
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  // Segundo TextField para a senha
                  onChanged: (text) {
                    senha = text;
                  },
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Senha',
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  child: Text('Logar'),
                  onPressed: () {
                    // quando o botão for pressionado, ele vai executar o login
                    if (email == 'luc4s.lyr4@gmail.com' && senha == '1234') {
                      print('Correto');
                    } else {
                      print('Login ou senha incorretos');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
