import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import 'app_loading_widget.dart';

class AppNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const AppNetworkImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    final displayWidth = width ?? MediaQuery.sizeOf(context).width;
    final cacheWidth = (displayWidth * pixelRatio).round();
    final cacheHeight =
        height == null ? null : (height! * pixelRatio).round();

    final image = imageUrl != null
        ? CachedNetworkImage(
            imageUrl: imageUrl!,
            fit: BoxFit.cover,
            width: width,
            height: height,
            memCacheWidth: cacheWidth,
            memCacheHeight: cacheHeight,
            fadeInDuration: Duration.zero,
            fadeOutDuration: Duration.zero,
            placeholder: (_, _) => const AppLoadingWidget(),
            errorWidget: (_, _, _) => const _Fallback(),
          )
        : const _Fallback();

    final sized = SizedBox(
      width: width ?? double.infinity,
      height: height ?? double.infinity,
      child: image,
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: sized);
    }
    return sized;
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Center(
        child: Icon(Icons.pets, size: AppSizes.iconLg, color: AppColors.secondaryText),
      ),
    );
  }
}
