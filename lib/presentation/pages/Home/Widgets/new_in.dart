import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/domain/product/usecase/get_new_in.dart';import '../../../../common/bloc/product/product_display_bloc.dart';
import '../../../../common/bloc/product/product_display_event.dart';
import '../../../../common/bloc/product/product_display_state.dart';
import '../../../../common/widget/product_card.dart';
import '../../../../domain/product/entity/product_entity.dart';
import '../../../../service_locator.dart';


class NewIn extends StatefulWidget {
  const NewIn({super.key});

  @override
  State<NewIn> createState() => _TopSellingState();
}

class _TopSellingState extends State<NewIn> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductDisplayBloc(
        useCase: s1<GetNewInUseCase>(),
      )..add(ProductDisplayEvent()),
      child: BlocBuilder<ProductDisplayBloc, ProductDisplayState>(
        builder: (context, state) {
          if (state.status == AppStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == AppStatus.failure) {
            return Center(child: Text("Error: ${state.message}"));
          }

          if (state.status == AppStatus.success) {
            final products = state.productDIsplayInfo ?? [];
            if (products.isEmpty) {
              return const Center(child: Text("No items found"));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _newIn(),
                const SizedBox(height: 20),
                _productsList(products),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

Widget _newIn() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Text(
      "New In",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    ),
  );
}

Widget _productsList(List<ProductEntity> products) {
  return SizedBox(
    height: 300,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: products.length,
      separatorBuilder: (context, index) => const SizedBox(width: 16),
      itemBuilder: (context, index) {
        return ProductCard(productEntity: products[index]);
      },
    ),
  );
}
