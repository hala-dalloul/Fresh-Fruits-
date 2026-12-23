import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';

import '../screens/deals_screen.dart';

class CategoryCard extends StatelessWidget {
  CategoryCard({super.key, this.title, this.numScreen});

  String? title;
  int? numScreen;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: EntryColors.paper,
      surfaceTintColor: EntryColors.paper,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => (DealsScreen(title: title)),
            ),
          );
        },
        child: Center(
          child: Padding(padding: EdgeInsets.all(10),child: Text(
            title != null ? title! : 'test',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: numScreen == 1 ? EntryColors.purple : EntryColors.orange,
            ),
          ),)
        ),
      ),
    );
  }
}
