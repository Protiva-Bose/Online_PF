import 'package:flutter/material.dart';
import 'package:online_portfolio/presentation/home/portfolio_home.dart';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Animated Portfolio",
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xff050505),
      ),
      home: const PortfolioHome(),
    );
  }
}
