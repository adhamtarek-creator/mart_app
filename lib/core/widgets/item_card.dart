import 'package:flutter/material.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/styles/textstyles.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      width: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: const [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, 2),
            color: Color.fromARGB(30, 0, 0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(Appassets.apple),
          SizedBox(height: 15),
          Text(
            "Red Apple",
            style: Textstyles.subtitle.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "1 KG",
            style: Textstyles.subtitle.copyWith(
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Text(
                "\$1.000",
                style: Textstyles.subtitle.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              Spacer(),
              SizedBox(
                height: 38,
                width: 38,
                child: FloatingActionButton(
                  backgroundColor: const Color.fromARGB(
                    255,
                    224,
                    191,
                    71,
                  ),
                  child: Icon(Icons.add, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
