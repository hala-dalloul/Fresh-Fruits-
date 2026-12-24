import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';
import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fresh_fruits_assignment/screens/item_details_screen.dart';

class ProductCard extends StatelessWidget {
  ProductCard({super.key, this.product});

  Product? product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 150,child: Card(
      color: EntryColors.paper,
      surfaceTintColor: EntryColors.paper,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: ((context)=> ItemDetailsScreen(product: product,))));
        },
        child:  Stack(
          children: [
            Center(child: CachedNetworkImage(
              imageUrl: product!.thumbnail!,
              fit: BoxFit.fill,
            ),),
            Positioned(
              top: 14,
              left: 14,
              child: IconButton(onPressed: () {}, icon: Icon(Icons.favorite)),
            ),
            Positioned(child: Text(product!.title!,style: TextStyle(fontWeight: FontWeight.w600),), bottom: 41, left: 14),
            Positioned(child: Text('${product!.price!}',style: TextStyle(fontWeight: FontWeight.w600)), bottom: 20, left: 14),
          ],
        )
      ),
    ));
  }
}
