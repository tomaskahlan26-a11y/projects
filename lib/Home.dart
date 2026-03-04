import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/app_colors.dart';
import 'package:grabber/productItem.dart';
import 'package:svg_flutter/svg.dart';
import 'model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<String> images = [
    "assets/banners/Slider 1.png",
    "assets/banners/Slider 2.png",
    "assets/banners/Slider 3.png"
  ];

  final List<CategoryModel> categories = [
    CategoryModel(name: "Fruits", image: "assets/category/fruits.png"),
    CategoryModel(name: "Milk&egg", image: "assets/category/egg.png"),
    CategoryModel(name: "Beverages", image: "assets/category/bavergas.png"),
    CategoryModel(name: "Fruits", image: "assets/category/fruits.png"),
    CategoryModel(name: "Milk&egg", image: "assets/category/egg.png"),
    CategoryModel(name: "Beverages", image: "assets/category/bavergas.png"),
  ];

  final List<ProductModel> products = [
    ProductModel(
        naame: "Banana",
        image: "assets/logo/star.png",
        price: "\$3.99",
        rate: "4.8",
        rateCount: "(287)",
        images: "assets/fruits/banana.png"),
    ProductModel(
        naame: "Orange",
        image: "assets/logo/star.png",
        price: "\$1.99",
        rate: "3.8",
        rateCount: "(287)",
        images: "assets/fruits/oragen.png"),
    ProductModel(
        naame: "Pepper",
        image: "assets/logo/star.png",
        price: "\$8.99",
        rate: "4.9",
        rateCount: "(287)",
        images: "assets/fruits/papper.png"),
  ];

  final List<ProductModel> basketList = [];

  void toggleSelection(ProductModel product) {
    setState(() {
      if (basketList.contains(product)) {
        basketList.remove(product);
      } else {
        basketList.add(product);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset("assets/logo/Vector.svg",
                height: 20.h, width: 20.w),
            SizedBox(width: 10.w),
            Text(
              "61 Hopper street..",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: 6.w),
            Icon(Icons.keyboard_arrow_down_rounded, size: 24.sp),
            const Spacer(),
            SvgPicture.asset("assets/logo/Icons.svg"),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 🔵 Banner
            CarouselSlider.builder(
              itemCount: images.length,
              itemBuilder: (context, index, realIndex) =>
                  Image.asset(images[index], fit: BoxFit.cover),
              options: CarouselOptions(
                height: 220.h,
                viewportFraction: 1,
                autoPlay: true,
              ),
            ),

            SizedBox(height: 20.h),

            /// 🔵 Categories
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    categories.length,
                        (index) => Padding(
                      padding: EdgeInsets.only(right: 15.w),
                      child: Column(
                        children: [
                          Container(
                            width: 70.w,
                            height: 70.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade200,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10.r),
                              child: Image.asset(
                                  categories[index].image),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            categories[index].name,
                            style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 25.h),

            /// 🔵 Section Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                children: [
                  Text(
                    "Fruits",
                    style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    "See all",
                    style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            /// 🔵 Products
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  products.length,
                      (index) => ProductsItem(
                    onTap: () =>
                        toggleSelection(products[index]),
                    name: products[index].naame,
                    images: products[index].images,
                    rate: products[index].rate,
                    price: products[index].price,
                    rateCount: products[index].rateCount,
                  ),
                ),
              ),
            ),

            SizedBox(height: 25.h),

            /// 🔵 Basket
            if (basketList.isNotEmpty)
              Padding(
                padding:
                EdgeInsets.symmetric(horizontal: 15.w),
                child: Container(
                  height: 70.h,
                  padding:
                  EdgeInsets.symmetric(horizontal: 10.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius:
                    BorderRadius.circular(10.r),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          scrollDirection:
                          Axis.horizontal,
                          itemCount: basketList.length > 3
                              ? 3
                              : basketList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                              EdgeInsets.only(right: 6.w),
                              child: Container(
                                width: 45.w,
                                height: 45.h,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding:
                                  EdgeInsets.all(6.r),
                                  child: Image.asset(
                                      basketList[index]
                                          .images),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Container(
                        width: 2.w,
                        height: 40.h,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "View Basket",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}