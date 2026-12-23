import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';
import 'package:fresh_fruits_assignment/repositories/category_repo.dart';
import 'package:fresh_fruits_assignment/view_models/init_gitit.dart';
import 'package:fresh_fruits_assignment/widget/category_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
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
      appBar: AppBar(
        title: Center(
          child: Text(
            'Categories',
            style: TextStyle(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: EntryColors.paper,
                child: FutureBuilder(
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
                    return GridView.builder(
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return CategoryCard(
                          title: categories[index],
                          numScreen: 2,
                        );
                      },
                      itemCount: categories.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: 1.5,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
