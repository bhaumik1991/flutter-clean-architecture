import 'package:flutter/material.dart';
import 'package:flutter_clean_arch/domain/entities/user_entity.dart';
import 'package:flutter_clean_arch/presentation/product/pages/product_page.dart';


class HomePage extends StatelessWidget {
  final User user;
  HomePage({required this.user});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome ${user.name}')),
      body: Center(
        child: ElevatedButton(
          child: Text('View Products'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductPage(token: user.token),
              ),
            );
          },
        ),
      ),
    );
  }
}