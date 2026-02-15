import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/emailform.dart';
import 'package:mart_app/core/widgets/item_card.dart';
import 'package:mart_app/featues/Items/ProductModels.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 60),
              Emailform(
                fillColor: const Color.fromARGB(255, 174, 92, 92),
                hinttext: "Search",
                prefixIcon: Icon(Icons.search_outlined),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Execlusive Offer",
                    style: Textstyles.subbody.copyWith(fontSize: 25),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: Textstyles.subtitle.copyWith(color: Colors.orange),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 250,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: excexlusiveOffers.length,

                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10);
                  },
                  itemBuilder: (context, index) {
                    return ItemCard(model: excexlusiveOffers[index]);
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Best Selling",
                    style: Textstyles.subbody.copyWith(fontSize: 25),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: Textstyles.subtitle.copyWith(color: Colors.orange),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 250,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: bestSelling.length,

                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10);
                  },
                  itemBuilder: (context, index) {
                    return ItemCard(model: bestSelling[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
