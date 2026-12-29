import 'package:flutter/material.dart';
import 'pages/token_home_page.dart';

void main() {
  runApp(const TokenApp());
}

class TokenApp extends StatelessWidget {
  const TokenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TokenHomePage(),
    );
  }
}
