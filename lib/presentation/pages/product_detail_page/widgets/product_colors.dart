import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/product/entity/product_color_entity.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_event.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_state.dart';

class ProductColors extends StatelessWidget {
  final ProductEntity productEntity;
  const ProductColors({super.key, required this.productEntity});

  // Helper Function: Hex String ko Color mein convert karne ke liye
  Color _getColorFromHex(String hexCode) {
    String cleanHex = hexCode.replaceAll('#', '');
    if (cleanHex.length == 6) {
      cleanHex = 'FF$cleanHex'; // Full opacity (FF) add karein agar missing ho
    }
    return Color(int.parse('0x$cleanHex'));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductColorSelectionBloc, ProductColorSelectionState>(
      builder: (context, state) {
        return Container(
          height: MediaQuery.of(context).size.height / 2,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16),
              topLeft: Radius.circular(16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Color',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.separated(
                  itemCount: productEntity.colors.length,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final colorItem = productEntity.colors[index];
                    final isSelected = state.selectColors?.title == colorItem.title;
                    return GestureDetector(
                      onTap: () {
                        context.read<ProductColorSelectionBloc>().add(
                          SelectColorsEvent(colorItem),
                        );
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 70,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.secondBackground,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // 1. Color Title Text
                            Text(
                              colorItem.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white70,
                              ),
                            ),

                            // 2. Color Circle + Check Icon
                            Row(
                              children: [
                                // Hex String se Color generate ho raha hai
                                Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: _getColorFromHex(colorItem.hexCode),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                if (isSelected)
                                  const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}