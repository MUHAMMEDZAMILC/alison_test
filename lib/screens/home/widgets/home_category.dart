import 'package:alison_test/screens/home/provider/home_provider.dart';
import 'package:alison_test/utils/contants/app_color.dart';
import 'package:alison_test/utils/contants/app_constans.dart';
import 'package:alison_test/utils/contants/app_dimensions.dart';
import 'package:alison_test/utils/extension/space_ext.dart';
import 'package:alison_test/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

import '../model/homedata_model.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, homeProvider, child) {
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppDimensions.defaultpadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    text: 'Categories',
                    weight: FontWeight.w600,
                    size: 16.sp,
                    color: AppColors.primary,
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Handle previous
                        },
                        child: Icon(Icons.arrow_back_ios, size: 16.sp, color: AppColors.primary),
                      ),
                      10.wBox,
                      GestureDetector(
                        onTap: () {
                          // Handle next
                        },
                        child: Icon(Icons.arrow_forward_ios, size: 16.sp, color: AppColors.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h),
            SizedBox(
              height: 112.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                itemCount: homeProvider.homedata?.categories?.length ?? 0,
                itemBuilder: (context, index) {
                  return _buildCategoryItem(homeProvider.homedata?.categories?[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryItem(CategoryElement? category) {
    return GestureDetector(
      onTap: () {
        // Handle category tap
      },
      child: Container(
        width: 70.w,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          children: [
            ClipOval(
              child: cachedImageWithShimmer(
                imageUrl: category?.category?.image ?? '',
                height: 70,
                width: 70,
                fit: BoxFit.cover,
                bdRadius: 35, // Half of width/height for circular effect
                errorWidget: Container(
                  height: 70.h,
                  width: 70.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade200,
                  ),
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 30.sp,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),
            ),
            10.hBox,
            AppText(
              text: category?.category?.name ?? '',
              textalign: TextAlign.center,
              weight: FontWeight.w500,
              size: 11.sp,
              maxline: 2,
            ),
          ],
        ),
      ),
    );
  }

  Widget cachedImageWithShimmer({
    required String imageUrl,
    double height = 50,
    double width = 50,
    BoxFit fit = BoxFit.cover,
    Widget? errorWidget,
    double bdRadius = 12,
  }) {
    return CachedNetworkImage(
      imageUrl: '${AppConstants.imageBaseUrl}$imageUrl',
      height: height.h,
      width: width.w,
      fit: fit,
      imageBuilder: (context, imageProvider) => Container(
        height: height.h,
        width: width.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(bdRadius)),
          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
        ),
      ),
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: height.h,
          width: width.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(bdRadius)),
            color: Colors.white,
          ),
        ),
      ),
      errorWidget: (context, url, error) =>
          errorWidget ??
          Container(
            height: height.h,
            width: width.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(bdRadius),
              color: Colors.grey.shade200,
            ),
            child: Icon(
              Icons.image_not_supported_outlined,
              size: 22.sp,
              color: Colors.grey.shade500,
            ),
          ),
    );
  }
}