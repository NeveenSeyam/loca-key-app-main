import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Widgets/custom_appbar.dart';

import '../../../Widgets/latest_offers_card.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar('WhishList'),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            height: 80,
            width: 380.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 280.w,
                  height: 100.h,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.w),
                      color: Colors.white,
                    ),
                    child: const TextField(
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Color(0xff9F9F9F),
                          ),
                          fillColor: Colors.amber,
                          border: OutlineInputBorder(
                            borderRadius: const BorderRadius.all(
                              const Radius.circular(12.0),
                            ),
                            borderSide: BorderSide(
                              width: 0,
                              style: BorderStyle.solid,
                            ),
                          ),
                        )),
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  width: 40.w,
                  height: 40.h,
                  child: Image.asset(
                    'assets/images/Slider.png',
                    // fit: BoxFit.scaleDown,
                    width: 10.w,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 700.0,
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 300,
                            childAspectRatio: 1 / 1.3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10),
                    itemCount: 10,
                    itemBuilder: (BuildContext ctx, index) {
                      return latestOffersCard(
                          'assets/images/powerpoint.png',
                          'Microsoft PowerPoint',
                          'Get it now with a Microsoft 365 subscription.',
                          '355',
                          '',
                          '');
                    }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
