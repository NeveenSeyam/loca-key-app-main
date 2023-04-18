import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loca_key_app/Module/Forget%20Password/forget_password1.dart';
import 'package:loca_key_app/Module/Forget%20Password/forget_password2.dart';
import 'package:loca_key_app/Module/Forget%20Password/forget_password3.dart';
import 'package:loca_key_app/Module/Forget%20Password/forget_password4.dart';
import 'package:loca_key_app/Module/Main/home/category.dart';
import 'package:loca_key_app/Module/OnBoarding/on_boarding_screen.dart';
import 'package:loca_key_app/Module/SignIn/sign_in.dart';
import 'package:loca_key_app/Module/SignUp/sign_up.dart';
import 'package:loca_key_app/Module/SignUp/signtest.dart';
import 'package:loca_key_app/Module/Splash/splash_screen2.dart';
import 'Module/Main/Cart/cart_screen.dart';
import 'Module/Main/My wishlist/wishlist.dart';
import 'Module/Main/home/home.dart';
import 'Module/Main/home_navegation.dart';
import 'Module/Profile/Components/AboutUs/about_us_screen.dart';
import 'Module/Profile/Components/ContactUs/contact_us_screen.dart';
import 'Module/Profile/Components/Languages/languages.dart';
import 'Module/Profile/Components/PasswordReset/reset_password.dart';
import 'Module/Profile/Components/ProfileInformation/edit_profile.dart';
import 'Module/Profile/Components/ProfileInformation/profile_information.dart';
import 'Module/Profile/profile.dart';
import 'Module/Splash/splash_screen1.dart';

void main() {
  runApp(
    ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: ((context, child) => MaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: '/splash_screen1',
            routes: {
              '/splash_screen1': (context) => const SplashScreen1(),
              '/splash_screen2': (context) => const SplashScreen2(),
              '/on_boarding_screen': (context) => const OnBoardingScreens(),
              '/sign_in_screen': (context) => const SignInScreen(),
              '/sign_up_screen': (context) => const SingUpScreen(),
              '/forget_password_screen': (context) => ForgetPasswordScreen(),
              '/forget_password_screen2': (context) => ForgetPasswordScreen2(),
              '/forget_password_screen3': (context) => ForgetPasswordScreen3(),
              '/forget_password_screen4': (context) => ForgetPasswordScreen4(),
              '/home_page_screen': (context) => HomePageScreen(),
              '/home_navegation_screen': (context) => HomeNavegator(),
              '/home_category_screen': (context) => CategoryScreen(),
              '/whish_list_screen': (context) => WishlistScreen(),
              '/card_screen': (context) => CartScreen(),
              '/profile_screen': (context) => ProfileScreen(),
              '/languages_screen': (context) => LanguagesScreen(),
              '/profile_info': (context) => ProfileInformation(),
              '/profile_edit': (context) => EditProfileScreen(),
              '/reset_password': (context) => ResetPassword(),
              '/contact_us_screen': (context) => ContactUsScreen(),
              '/about_us_screen': (context) => AboutUsScreen(),
            },
          )),
    ),
  );
}
