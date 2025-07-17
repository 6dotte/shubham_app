import 'package:flutter/material.dart';

class HomeNavigationScreen extends StatefulWidget {
  final int? page;

  const HomeNavigationScreen({super.key,this.page});

  @override
  State<HomeNavigationScreen> createState() => _HomeNavigationScreenState();
}

class _HomeNavigationScreenState extends State<HomeNavigationScreen> {
  int currentSelected = 0;

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}
