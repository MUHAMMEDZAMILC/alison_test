import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_dimensions.dart';
import 'package:alison_test/utils/extension/space_ext.dart';
import 'package:alison_test/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../widgets/image_widget.dart';
import '../model/homedata_model.dart';
import '../provider/home_provider.dart';

class ProductCarousel extends StatefulWidget {
  const ProductCarousel({Key? key}) : super(key: key);

  @override
  State<ProductCarousel> createState() => _ProductCarouselState();
}

class _ProductCarouselState extends State<ProductCarousel> {


  
  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
          builder: (context, homeProvider, child) {
        return Column(
          children: [
            CarouselSlider.builder(
              itemCount: homeProvider.homedata?.banner1?.length??0,
              itemBuilder: (context, index, realIndex) {
                return _buildCarouselCard(homeProvider.homedata?.banner1?[index]);
              },
              options: CarouselOptions(
                height: 170.h,
                viewportFraction: 0.85,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                onPageChanged: (index, reason) {
                  
                },
              ),
            ),
          ],
        );
      }
    );
  }

  Widget _buildCarouselCard(BannerModel? item) {
    return Container(
      width: 340.w,
      height: 170.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
       
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [

          // Content
          cachedImageWithShimmer(imageUrl: item?.image??'',width: 340.w,height: 170.h,fit: BoxFit.cover),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 10.h),
            child: Row(
              children: [
                // Left side - Text content
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                       text:  item?.subTitle??'',
                        color: AppColors.white,
                        size: 12.sp,
                        weight: FontWeight.w400,
                      ),
                    10.hBox,
                    AppText(
                       text:  item?.title??'',
                        color: AppColors.white,
                        size: 20.sp,
                        weight: FontWeight.w500,
                        maxline: 2,
                      ),
                      10.hBox,
                      
                      ElevatedButton(
                        onPressed: () {
                          // Handle shop now action
                        },
                        
                        style: ElevatedButton.styleFrom(
                        
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,

                            vertical: 0.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                        child: AppText(
                         text:  'Shop Now',
                         color: AppColors.primary,
                        size: 12.sp,
                        weight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Right side - Product image
                
              ],
            ),
          ),
        ],
      ),
    );
  }

  
}
