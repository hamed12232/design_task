import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/home_models.dart';
import 'most_order_card.dart';

class MostOrderList extends StatelessWidget {
  const MostOrderList({
    super.key,
    required this.items,
  });

  final List<MostOrderedProductModel> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          return MostOrderCard(item: items[index]);
        },
      ),
    );
  }
}

