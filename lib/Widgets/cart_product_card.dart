import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartProductCard extends StatefulWidget {
  String image;
  String title;
  String details;
  String price;

  CartProductCard(this.image, this.title, this.details, this.price,
      {super.key});

  @override
  State<CartProductCard> createState() => _CartProductCardState();
}

class _CartProductCardState extends State<CartProductCard> {
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170.w,
      height: 130.h,
      child: Card(
        child: Center(
            child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 122.w,
                child: Image.asset(
                  widget.image,
                  fit: BoxFit.fill,
                  width: double.infinity,
                  height: 130.h,
                ),
              ),
            ),
            Container(
              width: 220.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 18,
                        fontFamily: 'DINNextLTArabic',
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Text(
                      widget.details,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                        fontFamily: 'DINNextLTArabic',
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Text(
                      '${widget.price}\$',
                      style: TextStyle(
                        // fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                        fontFamily: 'DINNextLTArabic',
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.h, left: 8.w, right: 8.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    number > 0 ? number -= 1 : number = 0;
                                  });
                                },
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 11.w, vertical: 6.w),
                                    child: Text(
                                      '-',
                                      style: TextStyle(fontSize: 12.sp),
                                    ))),
                            SizedBox(
                              width: 6.w,
                            ),
                            Text(
                              '$number',
                              style: TextStyle(
                                // fontWeight: FontWeight.bold,
                                fontSize: 13.sp,
                                fontFamily: 'DINNextLTArabic',
                              ),
                            ),
                            SizedBox(
                              width: 6.w,
                            ),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    number += 1;
                                  });
                                },
                                child: Container(
                                    decoration: BoxDecoration(
                                      color: Color(0xffF57A38),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.w, vertical: 6.w),
                                    child: Text(
                                      '+',
                                      style: TextStyle(fontSize: 12.sp),
                                    ))),
                          ],
                        ),
                        // SizedBox(
                        //   width: 8.w,
                        // ),

                        Container(
                          width: 30.w,
                          height: 26.h,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(5.w),
                            // border: Border.all(color: Colors.grey),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 9.w, vertical: 5.w),
                            child: Image.asset(
                              'assets/images/Trash.png',
                              color: Colors.black,
                              width: 25,
                              height: 25,
                              fit: BoxFit.fill,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
