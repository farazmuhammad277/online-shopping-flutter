import 'package:flutter/cupertino.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

class ProductImages extends StatelessWidget {
  final ProductEntity productEntity;
  const ProductImages({super.key,required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 270,


      child: ListView.separated(
        scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
            final imageUrl = productEntity.images[index];
            return Container(
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: NetworkImage(imageUrl),fit:BoxFit.cover )
              ),
            );
          },
          separatorBuilder: (BuildContext context,int index){
            return SizedBox(width: 10,);

          },
          itemCount: productEntity.images.length),
    );
  }
}
