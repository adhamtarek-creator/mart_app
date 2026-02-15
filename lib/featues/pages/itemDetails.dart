import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/core/widgets/custom_button.dart';
import 'package:mart_app/featues/Items/ProductModels.dart';

class Itemdetails extends StatefulWidget {
  const Itemdetails({super.key, required this.model});
  final Productmodels model;
  @override
  State<Itemdetails> createState() => _ItemdetailsState();
}

class _ItemdetailsState extends State<Itemdetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          detailsHeader(context),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          widget.model.title ?? '',
                          style: Textstyles.subtitle.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(widget.model.qunatitiy ?? ""),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite_border),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Icon(Icons.remove, color: Appcolors.removeIcon),
                    SizedBox(width: 10),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blueGrey),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          "1",
                          style: Textstyles.subtitle.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.add, color: Appcolors.addIcon),
                    Spacer(),
                    Text(
                      "\$4.99",
                      style: Textstyles.title.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Divider(thickness: 0.7),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Product Detail",
                      style: Textstyles.subtitle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.arrow_back_sharp),
                  ],
                ),
                SizedBox(height: 10),
                Text(widget.model.describtion ?? ""),
                SizedBox(height: 20),
                Divider(thickness: 0.7),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      "Nutritions",
                      style: Textstyles.subtitle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Container(
                      height: 20,
                      width: 40,

                      color: Color(0xff7C7C7C),

                      child: Text("100gr"),
                    ),
                    SizedBox(width: 15),
                    Icon(Icons.arrow_back_ios),
                  ],
                ),
                SizedBox(height: 20),
                Divider(thickness: 0.7),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      "Review",
                      style: Textstyles.subtitle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    StarRating(
                      rating: 5,
                      color: const Color.fromARGB(255, 130, 109, 33),
                    ),
                    SizedBox(width: 15),
                    Icon(Icons.arrow_back_ios),
                  ],
                ),
                SizedBox(height: 15),
                CustomButton(
                  color: const Color.fromARGB(255, 195, 205, 86),
                  text: "Add To Cart",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Container detailsHeader(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.4,
      decoration: BoxDecoration(color: Appcolors.itemDetails),
      child: Column(
        children: [
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(),
              IconButton(onPressed: () {}, icon: Icon(Icons.share_outlined)),
            ],
          ),
          SizedBox(height: 20),
          Image.asset(widget.model.image ?? "", fit: BoxFit.cover),
        ],
      ),
    );
  }
}
