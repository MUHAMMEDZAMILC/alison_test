import 'package:alison_test/screens/home/provider/home_provider.dart';
import 'package:alison_test/screens/home/widgets/home_carosuel.dart';
import 'package:alison_test/screens/home/widgets/homeproduct_list.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_dimensions.dart';
import 'package:alison_test/utils/extension/space_ext.dart';
import 'package:alison_test/utils/helper/help_screensize.dart';
import 'package:alison_test/widgets/app_assetimage.dart';
import 'package:alison_test/widgets/app_svg.dart';
import 'package:alison_test/widgets/appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../widgets/home_category.dart';
import '../widgets/home_shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Future.microtask(() {
      context.read<HomeProvider>().gethomeData();
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBarMn(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppAssetImage(imagename: 'logo.png',width: 45.w,),
        
        ),
        actions: [
          AppSvg(assetName: 'searchIcon',width: 24.w,height: 24.h,color: AppColors.white,),
          AppDimensions.defgapHorizontal,
          AppSvg(assetName: 'heartIcon',width: 24.w,height: 24.h,color: AppColors.white,),
           AppDimensions.defgapHorizontal,
          AppSvg(assetName: 'bell',width: 24.w,height: 24.h,color: AppColors.white,),
           AppDimensions.defgapHorizontal,
        ],
        bgcolor: AppColors.primary,
      ),
      body:  Container(
        color: AppColors.white,
        width: ScreenUtils.screenWidth,
        height: ScreenUtils.screenHeight,
        child: SingleChildScrollView(
          child: Consumer<HomeProvider>(
          builder: (context, homeProvider, child) {
            // Show shimmer while loading
            if (homeProvider.ispageLoading) {
              return const HomeShimmer();
            }
              return Column(
                children: [
                  20.hBox,
                  ProductCarousel(),
                  20.hBox,
                  const CategoriesSection(),
                  20.hBox,
                  if(homeProvider.homedata?.suggestedProducts?.isNotEmpty ?? false)
                  HomeProductSection(title: 'Suggested Products',products:homeProvider.homedata?.suggestedProducts??[],),
                  20.hBox,
                  if(homeProvider.homedata?.flashSail?.isNotEmpty ?? false)
                  HomeProductSection(title: 'Flash Selling',products:homeProvider.homedata?.flashSail??[],),
                  if(homeProvider.homedata?.newarrivals?.isNotEmpty ?? false)
                  20.hBox,
                  if(homeProvider.homedata?.newarrivals?.isNotEmpty ?? false)
                  HomeProductSection(title: 'New Arrivals',products:homeProvider.homedata?.newarrivals??[],),
                   if(homeProvider.homedata?.bestSeller?.isNotEmpty ?? false)
                  20.hBox,
                   if(homeProvider.homedata?.bestSeller?.isNotEmpty ?? false)
                  HomeProductSection(title: 'Best Seller Products',products:homeProvider.homedata?.bestSeller??[],),
                    if(homeProvider.homedata?.ourProducts?.isNotEmpty ?? false)
                  20.hBox,
                    if(homeProvider.homedata?.ourProducts?.isNotEmpty ?? false)
                  HomeProductSection(title: 'Our Products',products:homeProvider.homedata?.ourProducts??[],),
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}