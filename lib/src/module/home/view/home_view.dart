import 'package:flutter/material.dart';
import 'package:poetry/src/module/home/api/home_api.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: () async {}, child: Text('get response'))
        ],
      ),
    ));
  }
}
