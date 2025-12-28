import 'package:alison_test/utils/contants/app_dimensions.dart';
import 'package:alison_test/widgets/app_svg.dart';
import 'package:alison_test/widgets/app_text.dart';
import 'package:alison_test/widgets/image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/contants/app_color.dart';
import '../../../utils/extension/space_ext.dart';
import '../model/homedata_model.dart';


class HomeProductSection extends StatelessWidget {
   HomeProductSection({super.key,required this.title,required this.products});
  String title;
   List<BestSeller> products= [];

  

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.defaultpadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: 
                title,
                size: 16.sp,
                weight: FontWeight.w500,
                
              ),
             Row(
                children: [
                   GestureDetector(
                    
                    onTap: () {
                      // Handle next
                    },
                    child: Icon(Icons.arrow_back_ios, size: 16.sp,color: AppColors.primary),
                  ),
                  
                  10.wBox,
                  GestureDetector(
                    
                    onTap: () {
                      // Handle next
                    },
                    child: Icon(Icons.arrow_forward_ios, size: 16.sp,color: AppColors.primary,),
                  ),
                ],
              ),
            ],
          ),
        ),
        10.hBox,

        SizedBox(
          height: 233.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return _buildProductCard(products[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(BestSeller? product) {
    return Container(
      width: 170.w,
margin: EdgeInsets.only(right: 10.w),
      decoration: BoxDecoration(
        color: AppColors.scaffoldbgColor,
        borderRadius: BorderRadius.circular(10.r),
       
       
      ),
      child: Padding(
        padding:  EdgeInsets.all(10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image with Favorite Button
            Stack(
              children: [
                Container(
                  height: 90.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(
                     Radius.circular(10.r),
                     
                    ),
                    
                  ),
                  child: cachedImageWithShimmer(imageUrl: product?.image??'')
                ),
                Positioned(
                  top: 0.h,
                  right: 0.w,
                  child: IconButton(
                    onPressed: () {
                      // Handle favorite toggle
                    },
                    icon: Icon(
                      product?.wishlist==1
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.brown.shade700,
                      size: 20.sp,
                    ),
                  ),
                ),
              ],
            ),
            
            // Product Details
            10.hBox,
            Padding(
              padding: EdgeInsets.all(0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(text: 
                    product?.category??'',
                    color: AppColors.primary,
                    size: 10.sp,
                    weight: FontWeight.w400,
                   
                    maxline: 1,
                  ),
                 5.hBox,
                  AppText(
                    text: product?.name??'',
                    size: 12.sp,
                    weight: FontWeight.w500,
                   maxline: 1,
                  ),
                  5.hBox,
                  Row(
                    children: [
                      AppText(
                        text: '₹ ${product?.price??0}',
                        size: 10.sp,
                        weight: FontWeight.w400,
                        color: AppColors.primary,

                      ),
                      5.wBox,
                       AppText(
                        text: '₹ ${product?.oldprice??0}',
                        size: 12.sp,
                        weight: FontWeight.w500,
                        decoration: TextDecoration.lineThrough,
                        deccolor: AppColors.textPrimary,

                      ),
                      
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(5.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha:  0.1),
                          blurRadius: 5.sp,
                          offset: const Offset(0, 4),
                          spreadRadius: 1,
                          
                        ),
                      ],
                    ),
                    height: 34.h,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                         AppText(text: 'Add',color: AppColors.primary,size: 12.sp,weight: FontWeight.w500,),
                         5.wBox,
                        AppSvg(assetName: 'cartIcon',color: AppColors.primary,),
                       
                      ],
                    ),
                   
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
