import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsItem extends StatelessWidget {
  final String name;
  final String images;
  final String rate;
  final String price;
  final String rateCount;
  final VoidCallback? onTap; // دالة اختيارية تُستدعى عند الضغط على زر الإضافة

  const ProductsItem({
    super.key,
    required this.name,
    required this.images,
    required this.rate,
    required this.price,
    required this.rateCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Container(
                  height: 160.h,
                  width: 150.w,
                  color: Colors.grey.shade200,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(images, width: 146.w),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 4.r,
                  child: IconButton(
                    onPressed: onTap, // استدعاء الدالة عند الضغط
                    icon: CircleAvatar(
                      radius: 20.r,
                      backgroundColor: Colors.white,
                      child: const Icon(Icons.add),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/logo/star.png",
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "$rate ($rateCount)",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}