import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_event.dart';
import 'package:online_shopping/common/bloc/product/product_display_state.dart';
import 'package:online_shopping/domain/product/usecase/get_favourite_products.dart';
import 'package:online_shopping/service_locator.dart';

import '../../../../common/widget/product_card.dart';
import '../../../../domain/product/entity/product_entity.dart';


class MyFavoritePage extends StatelessWidget {
  const MyFavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Favorites"),
        centerTitle: true,
      ),
      body: BlocProvider(
        create: (context) => ProductDisplayBloc(
          useCase: s1<GetFavouriteProductUseCase>(),
        )..add(ProductDisplayEvent()),
        child: BlocBuilder<ProductDisplayBloc, ProductDisplayState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == AppStatus.success) {
final products = state.productDIsplayInfo ?? [];

if (products.isEmpty) {
return Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text("No favorite products found."),
const SizedBox(height: 10),
ElevatedButton(
onPressed: () {
context
.read<ProductDisplayBloc>()
.add(ProductDisplayEvent());
},
child: const Text("Refresh"),
)
],
),
);}

            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<ProductDisplayBloc>()
                    .add(ProductDisplayEvent());
              },
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: _products(products),
              ),
            );
          }

            if (state.status == AppStatus.failure) {
              return Center(
                child: Text(
                  state.message.isNotEmpty
                      ? state.message
                      : "Please Try Again",
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

Widget _products(List<ProductEntity> products) {
  return GridView.builder(
    itemCount: products.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 0.6,
    ),
    itemBuilder: (BuildContext context, int index) {
      return ProductCard(productEntity: products[index]);
    },
  );
}