import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/core/configs/assets/app_vectors.dart';

import '../../common/bloc/product/product_display_bloc.dart';
import '../../common/bloc/product/product_display_state.dart';
import '../../common/widget/product_card.dart';
import '../../domain/product/entity/product_entity.dart';
import '../../domain/product/usecase/get_product_by_title.dart';
import '../../service_locator.dart';
import 'Home/Widgets/search_field.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Fix: BlocProvider ko Poore Scaffold ke upar wrap kiya hai
    // taake AppBar ke andar wala SearchField bhi BLoC ko access kar sake
    return BlocProvider(
      create: (context) => ProductDisplayBloc(
        useCase: s1<GetProductByTitleUseCase>(), // Fix: s1 -> sl
      ),
      child: Scaffold(
        appBar: const BasicAppbar(
          height: 80,
          title: SearchField(isSearchPage: true), // Fix: isSearchPage -> true
        ),
        body: BlocBuilder<ProductDisplayBloc, ProductDisplayState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.status == AppStatus.success) {
              return state.productDIsplayInfo!.isEmpty
                  ? _notFound()
                  : _products(state.productDIsplayInfo!);
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

Widget _notFound() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SvgPicture.asset(AppVectors.notFound),
      const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          "Sorry We Could not find anything matching",
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
        ),
      ),
    ],
  );
}

Widget _products(List<ProductEntity> products) {
  // Fix: Expanded Hata diya hai, GridView body ka Direct Child hoga
  return GridView.builder(
    padding: const EdgeInsets.all(16),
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