import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget with PreferredSizeWidget {
  @override
  final Size preferredSize;

  final String title;

  CustomAppBar(
    this.title, {
    Key? key,
  })  : preferredSize = Size.fromHeight(50.0),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Container(
          width: 50.w,
          height: 70.h,
          child: Image.asset(
            'assets/images/notification.png',
            fit: BoxFit.fill,
          )),
      actions: [Image.asset("assets/images/profileimage.png")],
      brightness: Brightness.dark,
      backgroundColor: Colors.transparent,
      elevation: 0.0,
      toolbarHeight: 100,
      title: Text(
        title,
        style: TextStyle(
            color: Colors.black, fontWeight: FontWeight.w200, fontSize: 18.sp),
      ),
      centerTitle: true,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      ),
    );
  }
}
