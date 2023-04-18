import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Widgets/custom_button.dart';
import 'package:loca_key_app/Widgets/on_boarding_content_custom.dart';
import 'package:loca_key_app/Widgets/page_view_indicator.dart';

class OnBoardingScreens extends StatefulWidget {
  const OnBoardingScreens({super.key});

  @override
  State<OnBoardingScreens> createState() => _OnBoardingScreensState();
}

class _OnBoardingScreensState extends State<OnBoardingScreens> {
  late PageController _pageController;
  int _currentPage = 0;
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.bottom]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
                child: PageView(
                  scrollDirection: Axis.horizontal,
                controller: _pageController,
                 physics: BouncingScrollPhysics(),
                onPageChanged: (int currentPage) {
                  setState(() => _currentPage = currentPage);
                },
                children: const [
                  OnBoardingContentCustom(
                    image: 'welcome image',
                  ),
                  OnBoardingContentCustom(
                    image: 'welcome image 2',
                  ),
                  OnBoardingContentCustom(
                    image: 'welcome image 3',
                  ),
                ],
              )),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Visibility(
                  visible: _currentPage<2,
                  maintainSize: true,
                  maintainState: true,
                  maintainAnimation: true,
                  child: Row(
                    children: [
                      PageViewIndicatorCustom(
                        isCurrentPage: _currentPage == 0,
                        marginEnd: 4.w,
                      ),
                      PageViewIndicatorCustom(
                        isCurrentPage: _currentPage == 1,
                        marginEnd: 4.w,
                      ),
                      PageViewIndicatorCustom(
                        isCurrentPage: _currentPage == 2,
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Visibility(
                  visible: _currentPage<2,
                  maintainSize: true,
                  maintainState: true,
                   maintainAnimation: true,
                  child: Padding(
                    padding:  EdgeInsetsDirectional.only(end: 20.w),
                    child: CustomButton(
                      width: 42,
                      height: 42,
                      backgroundColor:const Color(0xffFF7A18),
                      childWidget: const Icon(Icons.arrow_forward),
                      shape: const CircleBorder(),
                      onpressed: () {
                        _pageController.nextPage(
                          duration: const Duration(seconds: 1),
                          curve: Curves.easeInOutBack,
                        );
                    }
                    ),
                  ),
                ),
              ],
            ),
            Visibility(
              visible: _currentPage == 2,
              maintainSize: true,
              maintainState: true,
               maintainAnimation: true,
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 79.5.w),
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
                        'START',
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
            ),
            SizedBox(
              height: 96.h,
            )
          ],
        ),
      ),
    );
  }
}
