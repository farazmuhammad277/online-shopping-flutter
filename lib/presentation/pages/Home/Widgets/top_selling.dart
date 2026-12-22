import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_state.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/pages/Home/Widgets/new_in.dart';
import '../../../../common/bloc/product/product_display_event.dart';
import '../../../../common/widget/product_card.dart';
import '../../../../domain/product/usecase/product_usecase.dart';
import '../../../../service_locator.dart';

class TopSelling extends StatelessWidget {
  const TopSelling({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Inject the specific GetTopSellingUsecase into the reusable bloc
      create: (context) => ProductDisplayBloc(
        useCase: s1<GetTopSellingUsecase>(),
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
                _topSellingHeader(),
                const SizedBox(height: 20),
                _productsList(products),
                const SizedBox(height: 20),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _topSellingHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        "Top Selling",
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
}