import 'dart:async';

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
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  List<Product> _displayedProducts = [];
  int _totalProductsInCategory = 0;
  final int _limit = 10;
  bool _isInitialLoading = true;
  bool _isLoadingMore = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchInitialProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _fetchInitialProducts() async {
    setState(() {
      _isInitialLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await getIt<ProductRepo>().getProducts(
          widget.title!, _limit, 0);
      setState(() {
        _displayedProducts = result['products'];
        _totalProductsInCategory = result['total'];
        _isInitialLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isInitialLoading = false;
      });
    }
  }

  Future<void> _loadMoreProducts() async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      final result = await getIt<ProductRepo>().getProducts(
        widget.title!,
        _limit,
        _displayedProducts.length,
      );
      final List<Product> newProducts = result['products'];

      setState(() {
        _displayedProducts.addAll(newProducts);
        _isLoadingMore = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingMore = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load more: $e')),
        );
      }
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final trimmedQuery = query.trim();
      if (trimmedQuery.isEmpty) {
        _fetchInitialProducts();
      } else {
        setState(() {
          _isInitialLoading = true;
          _errorMessage = null;
        });
        try {
          final results = await getIt<ProductRepo>().searchProducts(trimmedQuery);
          List<Product> x=[];
          for(Product i in results){
            if(i.category == widget.title!){
              x.add(i);
            }
          }
          setState(() {
            _displayedProducts = x;
            _totalProductsInCategory = x.length;
            _isInitialLoading = false;
          });
        } catch (e) {
          setState(() {
            _errorMessage = e.toString();
            _isInitialLoading = false;
          });
        }
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    final int itemCount = _displayedProducts.length;

    return Scaffold(
        backgroundColor: EntryColors.yellow,
        appBar: AppBar(
          backgroundColor: EntryColors.yellow,
          actions: [IconButton(onPressed: () {}, icon: Icon(AppIcons.tune))],
        ),


        body: SizedBox.expand(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title!,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '$itemCount ${itemCount == 1 ? 'item' : 'items'}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: MediaQuery
                    .of(context)
                    .size
                    .height * 0.07,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      left: 30,
                      right: 30,
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchController.text = '';
                                  _onSearchChanged('');
                                });
                              },
                            )
                                : null,
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              _onSearchChanged(value);
                            });
                          },
                        ),
                        const SizedBox(height: 15),
                        Expanded(
                          child: _buildBodyContent(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),



  ));
}

Widget _buildBodyContent() {
  if (_isInitialLoading) {
    return const Center(child: CircularProgressIndicator());
  }
  if (_errorMessage != null) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error: $_errorMessage"),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _fetchInitialProducts,
            icon: const Icon(Icons.refresh),
            label: const Text("Try again"),
          ),
        ],
      ),
    );
  }
  if (_displayedProducts.isEmpty) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text(
            "No results",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  final bool hasMore = _searchController.text.isEmpty &&
      _displayedProducts.length < _totalProductsInCategory;

  return CustomScrollView(
    slivers: [
      SliverGrid(
        delegate: SliverChildBuilderDelegate(
              (context, index) =>
              ProductCard(product: _displayedProducts[index]),
          childCount: _displayedProducts.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          mainAxisExtent: 230,
        ),
      ),
      if (hasMore)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: _isLoadingMore
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
              onPressed: _loadMoreProducts,
              style: ElevatedButton.styleFrom(
                backgroundColor: EntryColors.yellow,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Load More",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
    ],
  );
}

}
