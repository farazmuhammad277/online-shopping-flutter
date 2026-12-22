import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/order/entities/order_entity.dart';
import 'package:online_shopping/presentation/bloc/order_display_bloc/order_display_bloc.dart';
import 'package:online_shopping/presentation/bloc/order_display_bloc/order_display_event.dart';
import 'package:online_shopping/presentation/bloc/order_display_bloc/order_display_state.dart';
import 'package:online_shopping/presentation/pages/settings/pages/widgets/order_detail_page.dart';

class MyFinalOrders extends StatelessWidget {
  const MyFinalOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Orders", style: TextStyle(fontWeight: FontWeight.bold)),
        toolbarHeight: 100,
      ),
      body: BlocProvider(
        create: (_) {
          return OrderDisplayBloc()..add(OrderProductDisplayEvent());
        },
        child: BlocBuilder<OrderDisplayBloc, OrderDisplayState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.status == AppStatus.fail) {
              return Text("Please Try Again");
            }
            if (state.status == AppStatus.success) {
              return _orders(state.productOrder);
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _orders(List<OrderEntity> orders) {
    return ListView.separated(
      itemBuilder: ((context, index) {
        return GestureDetector(
          onTap: () {
            AppNavigator.push(
              context,
              OrderDetailPage(orderEntity: orders[index]),
            );
          },
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.receipt_rounded),
                      const SizedBox(width: 20),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Order #${orders[index].code}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "${orders[index].products.length}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded),
                ],
              ),
            ),
          ),
        );
      }),
      separatorBuilder: (context, index) => SizedBox(height: 20),
      itemCount: orders.length,
    );
  }
}
