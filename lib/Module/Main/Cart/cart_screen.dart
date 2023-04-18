import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Widgets/custom_appbar.dart';

import '../../../Widgets/cart_product_card.dart';
import '../../../Widgets/custom_button.dart';
import '../../../Widgets/latest_offers_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar('WhishList'),
      body: Column(
        children: [
          SizedBox(
            height: 570.h,
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: ListView.builder(
                  itemCount: 8,
                  itemBuilder: (BuildContext ctx, index) {
                    return CartProductCard(
                      'assets/images/powerpoint.png',
                      'Microsoft PowerPoint',
                      'Get it now with a Microsoft 365 subscription.',
                      '355',
                    );
                  }),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(5, 1), // changes position of shadow
                ),
              ],
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20.w),
                topLeft: Radius.circular(20.w),
              ),
            ),
            alignment: Alignment.bottomCenter,
            width: double.infinity,
            height: 113.5.h,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total price",
                        style: TextStyle(fontSize: 15.sp),
                      ),
                      Text(
                        "250\$",
                        style: TextStyle(fontSize: 15.sp),
                      ),
                    ],
                  ),
                  Container(
                    width: 187.w,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                          context, '/sign_in_screen'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffF57A38),
                        minimumSize: Size(
                          216.w,
                          42.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Spacer(),
                          Text(
                            'Check Out',
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontFamily: 'DINNEXTLTARABIC',
                              fontWeight: FontWeight.w300,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.arrow_forward)
                        ],
                      ),
                    ),
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}
