import 'package:alison_test/screens/auth/view/login_screen.dart';
import 'package:alison_test/services/sharedpref_service.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/helper/helper_pagenavigator.dart';
import 'package:alison_test/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../home/view/home_screen.dart';

class BottonnavScreen extends StatefulWidget {
  const BottonnavScreen({super.key});

  @override
  State<BottonnavScreen> createState() => _BottonnavScreenState();
}

class _BottonnavScreenState extends State<BottonnavScreen> {
  int _currentIndex = 0;

  // List of screens for each tab
  final List<Widget> _screens = [
    const HomeScreen(),
    const CategoryScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        unselectedItemColor: AppColors.unselectedlabelColor,
        selectedItemColor: AppColors.primary,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14.sp
        ),
        items:  [
          BottomNavigationBarItem(
            icon: AppSvg(assetName: 'homeIcon',width: 20.h,height: 20.h,),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: AppSvg(assetName: 'categoryIcon',width: 20.h,height: 20.h,),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: AppSvg(assetName: 'cartbagIocn',width: 20.h,height: 20.h,),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: AppSvg(assetName: 'profileIcon',width: 20.h,height: 20.h,),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


// Category Screen
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Category'),
      ),
      body: const Center(
        child: Text(
          'Category Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

// Cart Screen
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
      ),
      body: const Center(
        child: Text(
          'Cart Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

// Profile Screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
       SharedPrefService.clear();
       Screen.openAsNewPage(context, LoginScreen());
          },
          child: const Text('Logout'),
        ),
      ),
      
    );
  }
}