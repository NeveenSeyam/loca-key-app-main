import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Module/Main/My%20wishlist/wishlist.dart';
import 'package:loca_key_app/Module/Main/home/home.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loca_key_app/Module/Profile/profile.dart';

import 'Cart/cart_screen.dart';

class HomeNavegator extends StatefulWidget {
  const HomeNavegator({super.key});

  @override
  State<HomeNavegator> createState() => _HomeNavegatorState();
}

class _HomeNavegatorState extends State<HomeNavegator> {
  int pageIndex = 0;

  final pages = [
    const HomePageScreen(),
    const CartScreen(),
    const HomePageScreen(),
    const WishlistScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffC4DFCB),
      body: pages[pageIndex],
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: const BorderRadius.only(
          //   topLeft: Radius.circular(20),
          //   topRight: Radius.circular(20),
          // ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                IconButton(
                    enableFeedback: false,
                    onPressed: () {
                      setState(() {
                        pageIndex = 0;
                      });
                    },
                    icon: pageIndex == 0
                        ? SvgPicture.asset(
                            'assets/images/Home.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Color(0xffF57A38),
                            matchTextDirection: true,
                          )
                        : SvgPicture.asset(
                            'assets/images/Home.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Colors.black,
                            matchTextDirection: true,
                          )),
                Text(
                  'Home',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: pageIndex == 0 ? Color(0xffF57A38) : Colors.black),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                    enableFeedback: false,
                    onPressed: () {
                      setState(() {
                        pageIndex = 1;
                      });
                    },
                    icon: pageIndex == 1
                        ? SvgPicture.asset(
                            'assets/images/bag.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Color(0xffF57A38),
                            matchTextDirection: true,
                          )
                        : SvgPicture.asset(
                            'assets/images/bag.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Colors.black,
                            matchTextDirection: true,
                          )),
                Text(
                  'Cart',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: pageIndex == 1 ? Color(0xffF57A38) : Colors.black),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  enableFeedback: false,
                  onPressed: () {
                    setState(() {
                      pageIndex = 2;
                    });
                  },
                  icon: pageIndex == 2
                      ? SvgPicture.asset(
                          'assets/images/order.svg',
                          width: 20.w,
                          height: 20.h,
                          color: Color(0xffF57A38),
                          matchTextDirection: true,
                        )
                      : SvgPicture.asset(
                          'assets/images/order.svg',
                          width: 20.w,
                          height: 20.h,
                          color: Colors.black,
                          matchTextDirection: true,
                        ),
                ),
                Text(
                  'Order',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: pageIndex == 2 ? Color(0xffF57A38) : Colors.black),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                    enableFeedback: false,
                    onPressed: () {
                      setState(() {
                        pageIndex = 3;
                      });
                    },
                    icon: pageIndex == 3
                        ? SvgPicture.asset(
                            'assets/images/Heart.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Color(0xffF57A38),
                            matchTextDirection: true,
                          )
                        : SvgPicture.asset(
                            'assets/images/Heart.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Colors.black,
                            matchTextDirection: true,
                          )),
                Text(
                  'WhishList',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: pageIndex == 3 ? Color(0xffF57A38) : Colors.black),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                    enableFeedback: false,
                    onPressed: () {
                      setState(() {
                        pageIndex = 4;
                      });
                    },
                    icon: pageIndex == 4
                        ? SvgPicture.asset(
                            'assets/images/User.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Colors.orange,
                            matchTextDirection: true,
                          )
                        : SvgPicture.asset(
                            'assets/images/User.svg',
                            width: 20.w,
                            height: 20.h,
                            color: Colors.black,
                            matchTextDirection: true,
                          )),
                Text(
                  'Profile',
                  style: TextStyle(
                      fontSize: 10.sp,
                      color: pageIndex == 4 ? Colors.orange : Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
