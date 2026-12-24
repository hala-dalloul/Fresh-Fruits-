import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';
import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ItemDetailsScreen extends StatefulWidget {
  ItemDetailsScreen({super.key, this.product});

  Product? product;

  @override
  State<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends State<ItemDetailsScreen> {
  late Product p = widget.product!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.share))],
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Center(child: CachedNetworkImage(imageUrl: p.thumbnail!)),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    border: Border.all(color: AppTheme.primary_color, width: 4),
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(20),
                      right: Radius.circular(20),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          p.category!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        Text(
                          p.title!,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        Row(
                          children: [
                            Text("\$${(p.price! * p.discountPercentage!).toStringAsFixed(2)}",style: TextStyle(fontSize: 25,fontWeight: FontWeight.w500,color: EntryColors.orange),textAlign: TextAlign.left,),
                            SizedBox(width: 30,),
                            Text(
                              '${p.discountPercentage}',
                              style: TextStyle(
                                  fontSize: 18,fontWeight: FontWeight.w500,color: Colors.grey
                              ),
                            ),
                            SizedBox(width: 5,),
                            Text("old price:\$${p.price}",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: EntryColors.orange),textAlign: TextAlign.left,),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Icon(Icons.star, color: EntryColors.yellow),
                            Text('${p.rating}',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500,color: Colors.grey),textAlign: TextAlign.left,),
                          ],
                        ),
                        SizedBox(height: 20,),
                        Text(p.description!, style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400,)),
                        SizedBox(height: 100,),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                child: Text('Add to Cart'),
                              ),
                            ),
                            SizedBox(width: 10),
                            IconButton(
                              onPressed: () {},
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.green,
                                padding: const EdgeInsets.all(12),
                              ),
                              icon: const Icon(
                                Icons.favorite,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
