import 'package:flutter/material.dart';
import 'package:mart_app/core/widgets/item_card.dart';

class ItemsRow extends StatelessWidget {
  const ItemsRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 2,
    
        separatorBuilder: (context, index) {
          return SizedBox(width: 10);
        },
        itemBuilder: (context, index) {
          return ItemCard();
        },
      ),
    );
  }
}
