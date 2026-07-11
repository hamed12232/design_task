import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/home_models.dart';
import 'reorder_card.dart';

class ReorderList extends StatelessWidget {
  const ReorderList({
    super.key,
    required this.items,
  });

  final List<ReorderRestaurantModel> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          return ReorderCard(item: items[index]);
        },
      ),
    );
  }
}

