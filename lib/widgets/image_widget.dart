import 'package:alison_test/utils/contants/app_constans.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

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
        errorWidget ?? simpleErrorImage(size: 22, bdRadius: bdRadius),
  );
}

Widget simpleErrorImage({double size = 22, double bdRadius = 12}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(bdRadius),
      color: Colors.grey.shade200,
    ),
    child: Icon(
      Icons.image_not_supported_outlined,
      size: size.sp,
      color: Colors.grey.shade500,
    ),
  );
}
