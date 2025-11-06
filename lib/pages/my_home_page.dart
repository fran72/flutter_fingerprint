import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final LocalAuthentication auth = LocalAuthentication();
  String _status = "No autenticado";

  Future<void> _authenticate() async {
    bool canCheckBiometrics = await auth.canCheckBiometrics;
    bool isAuthenticated = false;

    if (canCheckBiometrics) {
      try {
        isAuthenticated = await auth.authenticate(
          localizedReason: 'Escanea tu huella para continuar',
          biometricOnly: true,
        );
        debugPrint('isAuthenticated........$isAuthenticated');
        debugPrint('auth........${auth.getAvailableBiometrics()}');
      } catch (e) {
        debugPrint("Error: $e");
      }
    }

    setState(() {
      _status = isAuthenticated ? "Autenticado con éxito" : "Error o cancelado";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Auth con Huella")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_status),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _authenticate,
              child: const Text("Autenticar con huella"),
            ),
          ],
        ),
      ),
    );
  }
}
