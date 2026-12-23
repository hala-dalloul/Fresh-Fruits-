import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_icons.dart';
import 'package:fresh_fruits_assignment/constants/app_theme.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';
import 'package:fresh_fruits_assignment/models/product.dart';
import 'package:fresh_fruits_assignment/repositories/product_repo.dart';
import 'package:fresh_fruits_assignment/view_models/init_gitit.dart';
import 'package:fresh_fruits_assignment/widget/product_card.dart';

class DealsScreen extends StatefulWidget {
  DealsScreen({super.key, this.title});
  String? title;

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  late Future<List<Product>> _products;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProducts(widget.title);
  }
  void getProducts(String? slug){
    _products = getIt<ProductRepo>().getProducts(slug!);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EntryColors.yellow,
      appBar: AppBar(
        backgroundColor: EntryColors.yellow,
        actions: [IconButton(onPressed: () {}, icon: Icon(AppIcons.tune))],
      ),
      body: SizedBox.expand(child:Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Column(
              children: [
                Text(
                  widget.title!,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                Text(
                  '${5}item',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.07,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(top: 10,left: 30,right: 30),
                child: Column(
                  children: [
                    FutureBuilder(
                      future: _products,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (snapshot.hasError) {
                          return Center(
                            child: Column(
                              children: [
                                Text("Error: ${snapshot.error}"),
                                SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    setState(() {
                                      getProducts(widget.title);
                                    });
                                  },
                                  icon: const Icon(Icons.refresh),
                                  label: const Text("try again"),
                                ),
                              ],
                            ),
                          );
                        }

                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Center(child: Text("Fail"));
                        }
                        print(snapshot.data);

                        final products = snapshot.data!;
                        print(products.length);
                        return GridView.builder(
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return ProductCard(
                              product: products[index],
                            );
                          },
                          itemCount: products.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            mainAxisExtent: 230
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),)
    );
  }
}

