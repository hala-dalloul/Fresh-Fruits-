import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fresh_fruits_assignment/constants/entry_colors.dart';

class CategoryCard extends StatelessWidget {
  CategoryCard({super.key, this.title});

  String? title;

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
            MaterialPageRoute(builder: (context) => z()),
          );
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          child: Text(
            title != null ? title! : 'test',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: EntryColors.purple,
            ),
          ),
        ),
      ),
    );
  }
}
