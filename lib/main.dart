import 'package:flutter/material.dart';
import 'leftpannel.dart';
import 'rightpannel.dart';

void main() {
  runApp(const NammaRationApp());
}

class NammaRationApp extends StatelessWidget {
  const NammaRationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Namma Ration',
      theme: ThemeData(fontFamily: 'Arial', useMaterial3: true),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      body: isWide
          ? Row(
              children: const [
                Expanded(flex: 5, child: LeftPanel()),
                Expanded(flex: 4, child: RightPanel()),
              ],
            )
          : const SingleChildScrollView(
              child: Column(children: [LeftPanel(), RightPanel()]),
            ),
    );
  }
}
