import 'package:aplicacion_upea_2/features/auth/infrastructure/datasource/auth_datasource_impl.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoginView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = await AuthDatasourceImpl().login('test1@google.com','Abc123');          
          debugPrint(
            """
            ${user.fullName}
            ${user.email}
            """
          );
        },
        child: const Icon(Icons.login_outlined),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});
  
  @override
  Widget build(BuildContext context) {
    final ColorScheme = Theme.of( context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme,
      body: SafeArea(child: Center()),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Login Screen', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/register');
            },
            child: const Text('Go to Register'),
          ),
        ],
      ),
    ));
  }
}
