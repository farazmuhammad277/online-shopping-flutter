import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_shopping/common/bloc/product/product_display_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_event.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/core/configs/assets/app_vectors.dart';
import 'package:online_shopping/presentation/pages/search.dart';

class SearchField extends StatelessWidget {
  final bool isSearchPage;

  const SearchField({
    super.key,
    this.isSearchPage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: TextField(
        readOnly: !isSearchPage,
        autofocus: isSearchPage,
        onChanged: (value) {
          // Fix: isSearchPage jab TRUE ho tabhi BLoC event trigger ho
          if (isSearchPage) {
            context.read<ProductDisplayBloc>().add(ProductDisplayEvent(params: value));
          }
        },
        onTap: () {
          if (!isSearchPage) {
            AppNavigator.push(context, const SearchPage());
          }
        },
        decoration: InputDecoration(
          hintText: "Search Here",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          prefixIcon: SvgPicture.asset(AppVectors.search, fit: BoxFit.none),
        ),
      ),
    );
  }
}