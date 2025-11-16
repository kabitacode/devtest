import 'package:devtest/data/data_icon.dart';
import 'package:devtest/data/product.dart';
import 'package:devtest/screens/mall_screen.dart';
import 'package:devtest/widget/custom_card.dart';
import 'package:flutter/material.dart';
import 'package:devtest/utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                color: AppColors.primary,
                width: double.infinity,
                height: 190,
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 5, top: 10),
                      child: Text(
                        "Logo".toUpperCase(),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                          fontSize: 30,
                        ),
                      ),
                    ),
                    Flex(
                      direction: Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Container(color: AppColors.white, height: 1),
                        ),
                        Flexible(
                          flex: 1,
                          child: Text(
                            "Next Appoinment".toUpperCase(),
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                              fontSize: 8,
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(color: AppColors.white, height: 1),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Flex(
                        direction: Axis.horizontal,
                        children: [
                          Expanded(
                            flex: 0,
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/IconCalender.png',
                                  width: 12,
                                  height: 12,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "14 Oct 2020",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/IconClock.png',
                                  width: 12,
                                  height: 12,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "12:30 PM",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 0,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/images/IconLocation.png',
                                  width: 12,
                                  height: 12,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  "123 Plant Street, 1/1 ...",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.white,
                                    fontSize: 11,
                                  ),
                                ),
                                SizedBox(width: 7),
                                Image.asset(
                                  'assets/images/IconArrow.png',
                                  width: 15,
                                  height: 15,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 15,
                      ),
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Flex(
                        direction: Axis.horizontal,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: AppColors.gray,
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Credit".toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Expanded(
                                    child: Text(
                                      "RM100.00",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: AppColors.gray,
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Points".toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Expanded(
                                    child: Text(
                                      "10",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Column(
                                children: [
                                  Text(
                                    "Package".toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  SizedBox(height: 1),
                                  Expanded(
                                    child: Text(
                                      "1",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                "assets/images/Image.jpg",
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                        height: 55,
                        "assets/images/ButtonShop.png",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                        height: 55,
                        "assets/images/ButtonServices.png",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Image.asset(
                        height: 55,
                        "assets/images/ButtonPosts.png",
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 20, top: 5, right: 10),
                child: SizedBox(
                  height: 70,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: dataIconButton.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () {},
                          child: Image.asset(dataIconButton[index]),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                color: AppColors.secondary,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "New Services".toUpperCase(),
                                style: TextStyle(
                                  fontSize: 15,
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Recomended based on your preference",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.black,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (context) => const MallScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.black,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: SizedBox(
                        height: 270,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: productData.length,
                          itemBuilder: (context, index) {
                            return CustomCard(
                              product: productData[index],
                              isHorizontal: true,
                            );
                          },
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 20,
                        right: 10,
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: Image.asset(
                              "assets/images/ShopPlantsIconMain.png",
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: SizedBox(
                              height: 60,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: dataIconPlants.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.only(right: 15),
                                    child: GestureDetector(
                                      onTap: () {},
                                      child: Image.asset(dataIconPlants[index]),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/wrapperImage.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                height: 170,
                width: double.infinity,
                child: Container(),
              ),

              Transform.translate(
                offset: Offset(0, -15),
                child: Container(
                  color: AppColors.background,
                  padding: EdgeInsets.all(20),
                  child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.7,
                    ),
                    shrinkWrap: true,
                    itemCount: productData.length,
                    itemBuilder: (context, index) {
                      return CustomCard(
                        product: productData[index],
                        isCardNoPrice: true,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
