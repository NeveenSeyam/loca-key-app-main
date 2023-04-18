import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class typeWidget extends StatefulWidget {
  const typeWidget({super.key});

  @override
  State<typeWidget> createState() => _typeWidgetState();
}

class _typeWidgetState extends State<typeWidget> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        TextButton(
          onPressed: () {
            setState(() {
              pageIndex = 0;
            });
          },
          child: pageIndex == 0
              ? Container(
                  width: 70.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF57A38),
                    borderRadius: BorderRadius.circular(10.w),
                    // border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Text(
                      "All",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    // color: Colors.orange[300],
                    borderRadius: BorderRadius.circular(10.w),
                    border: Border.all(
                      color: Color(0xffF57A38),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "All",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
        ),
        TextButton(
          onPressed: () {
            setState(() {
              pageIndex = 1;
            });
          },
          child: pageIndex == 1
              ? Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF57A38),
                    borderRadius: BorderRadius.circular(10.w),
                    // border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Text(
                      "Office",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    // color: Colors.orange[300],
                    borderRadius: BorderRadius.circular(10.w),
                    border: Border.all(
                      color: Color(0xffF57A38),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Office",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
        ),
        TextButton(
          onPressed: () {
            setState(() {
              pageIndex = 2;
            });
          },
          child: pageIndex == 2
              ? Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF57A38),
                    borderRadius: BorderRadius.circular(10.w),
                    // border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Text(
                      "Adobe",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    // color: Colors.orange[300],
                    borderRadius: BorderRadius.circular(10.w),
                    border: Border.all(
                      color: Color(0xffF57A38),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Adobe",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
        ),
        TextButton(
          onPressed: () {
            setState(() {
              pageIndex = 3;
            });
          },
          child: pageIndex == 3
              ? Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF57A38),
                    borderRadius: BorderRadius.circular(10.w),
                    // border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Text(
                      "Windows",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    // color: Colors.orange[300],
                    borderRadius: BorderRadius.circular(10.w),
                    border: Border.all(
                      color: Color(0xffF57A38),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Windows",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
        ),
        TextButton(
          onPressed: () {
            setState(() {
              pageIndex = 4;
            });
          },
          child: pageIndex == 4
              ? Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Color(0xffF57A38),
                    borderRadius: BorderRadius.circular(10.w),
                    // border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Text(
                      "Adobe",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              : Container(
                  width: 60.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    // color: Colors.orange[300],
                    borderRadius: BorderRadius.circular(10.w),
                    border: Border.all(
                      color: Color(0xffF57A38),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Adobe",
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
