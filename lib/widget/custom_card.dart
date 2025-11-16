import 'package:devtest/models/product_model.dart';
import 'package:devtest/screens/detail_screen.dart';
import 'package:devtest/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final ProductModel product;
  final bool isHorizontal;
  final bool isCardDiscount;
  final bool isCardNoPrice;

  const CustomCard({
    super.key,
    required this.product,
    this.isHorizontal = false,
    this.isCardDiscount = false,
    this.isCardNoPrice = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(product: product),
          ),
        );
      },
      child: Container(
        width: isHorizontal ? 150 : null,
        margin: isHorizontal ? EdgeInsets.only(right: 10) : null,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.vertical(
                    top: Radius.circular(5),
                  ),
                  child: Image.asset(
                    product.image,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                if (isCardDiscount && product.isDiscount)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Image.asset(
                      "assets/images/icon50.png",
                      width: 40,
                      height: 40,
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 5),
                  Text(
                    product.title,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.typography,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    product.description,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5),
                  if (isCardDiscount && product.isDiscount)
                    Text(
                      "RM ${product.discounnt.toString()}",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.typography,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  if (!isCardNoPrice)
                    Text(
                      "RM ${product.price.toString()}",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.green,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
