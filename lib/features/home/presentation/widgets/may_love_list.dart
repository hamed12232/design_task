import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/home_models.dart';
import 'may_love_card.dart';

class MayLoveList extends StatelessWidget {
  const MayLoveList({
    super.key,
    required this.items,
  });

  final List<MayLoveOfferModel> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          return MayLoveCard(item: items[index]);
        },
      ),
    );
  }
}

