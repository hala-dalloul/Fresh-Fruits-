import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/app_icons.dart';
import 'package:fresh_fruits_assignment/models/category.dart';
import 'package:fresh_fruits_assignment/repositories/category_repo.dart';
import 'package:fresh_fruits_assignment/screens/category_screen.dart';
import 'package:fresh_fruits_assignment/view_models/init_gitit.dart';
import 'package:fresh_fruits_assignment/widget/category_card.dart';
import 'package:fresh_fruits_assignment/widget/common_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var list = [
    ['Recomended\n Recipe Today', 'assets/images/recommended_recipe_today.png'],
    ['Fresh Fruits\n Delivery', 'assets/images/fresh_fruits_delivery.png'],
  ];
  late Future<List<String>> _categories;

  @override
  void initState() {
    super.initState();
    getCategories();
  }

  void getCategories() {
    _categories = getIt<CategoryRepo>().getCategoryName();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 28, right: 5, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning',
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
                textAlign: TextAlign.start,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rafatul Islam',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(AppIcons.notification),
                  ),
                ],
              ),
              SizedBox(
                height: 166,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    var i = list[index];
                    return CommonCards(title: i[0], image: i[1]);
                  },
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                  ),
                  IconButton(
                    padding: EdgeInsets.only(right: 20),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoryScreen(),
                        ),
                      );
                    },
                    icon: Icon(AppIcons.arrow_forward, size: 30),
                  ),
                ],
              ),
              FutureBuilder<List<String>>(
                future: _categories,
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
                                getCategories();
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

                  final categories = snapshot.data!;
                  print(categories.length);
                  return InkWell(
                    focusColor: Colors.yellow,
                    child: SizedBox(
                      height: 75,

                      child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return CategoryCard(title: categories[index],numScreen: 1,);
                        },
                        itemCount: 10,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Trending Deals',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
                  ),
                  IconButton(
                    padding: EdgeInsets.only(right: 20),
                    onPressed: () {},
                    icon: Icon(AppIcons.arrow_forward, size: 30),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
