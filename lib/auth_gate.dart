import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
import 'screens/loginScreen.dart'; // login screen
import 'screens/main_screen.dart'; // the main screen :p

class AuthGate extends StatelessWidget {
  const AuthGate({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Usamos o Provider para obter a instância do AuthService
    final authService = Provider.of<AuthService>(context, listen: false);

    return StreamBuilder<User?>(
      stream: authService.user, // Ouve as mudanças de login/logout
      builder: (context, snapshot) {
        // Se o usuário está logado, mostra a tela principal
        if (snapshot.hasData) {
          return const MainScreenExample();
        }

        // Se não, mostra a tela de login
        return const LoginScreen();
      },
    );
  }
}