import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arch/injection_container.dart';
import 'package:flutter_clean_arch/presentation/product/product_bloc/product_bloc.dart';
import 'package:flutter_clean_arch/presentation/product/product_bloc/product_event.dart';
import 'package:flutter_clean_arch/presentation/product/product_bloc/product_state.dart';

class ProductPage extends StatelessWidget {
  final String token;

  ProductPage({required this.token});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductBloc(sl())..add(LoadProducts(token)),
      child: Scaffold(
        appBar: AppBar(title: Text("Products")),
        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is ProductLoaded) {
              return ListView.builder(
                itemCount: state.products.length,
                itemBuilder: (_, i) {
                  final p = state.products[i];
                  return ListTile(
                    title: Text(p.title),
                    subtitle: Text("\$${p.price}"),
                  );
                },
              );
            } else if (state is ProductError) {
              return Center(child: Text(state.errorMsg));
            }
            return Container();
          },
        ),
      ),
    );
  }
}
