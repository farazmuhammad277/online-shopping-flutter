import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_event.dart';
import '../../../../common/helper/bottom_sheet/app_bottomsheet.dart';
import '../../../bloc/product_color_selection_bloc/product_color_selection_state.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_colors.dart';

class SelectedColor extends StatelessWidget {
  final ProductEntity productEntity;
  const SelectedColor({super.key, required this.productEntity});

  // Helper function to convert hex String to Color
  Color _getColorFromHex(String hexCode) {
    String cleanHex = hexCode.replaceAll('#', '');
    if (cleanHex.length == 6) {
      cleanHex = 'FF$cleanHex';
    }
    return Color(int.parse('0x$cleanHex'));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductColorSelectionBloc, ProductColorSelectionState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {

            AppBottomSheet.display(
              context,
              BlocProvider<ProductColorSelectionBloc>.value(
                value: context.read<ProductColorSelectionBloc>()
                  ..add(LoadProductColorsEvent(productEntity.colors)),
                child: ProductColors(productEntity: productEntity),
              ),
            );
          },
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 1. Dynamic Text (Selected Color Title OR "Select Color")
                Text(
                  state.selectColors != null
                      ? state.selectColors!.title
                      : 'Select Color',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),

                Row(
                  children: [
                    // 2. Dynamic Color Circle (Orange ki jagah active color aayega)
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: state.selectColors != null
                            ? _getColorFromHex(state.selectColors!.hexCode)
                            : Colors.orange, // Default fallback color
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}