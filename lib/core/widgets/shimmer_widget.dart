import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_colors.dart';

class ShimmerWidget extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerWidget({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.shimmerBase,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class VideoFeedShimmer extends StatelessWidget {
  const VideoFeedShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ShimmerWidget(width: 120, height: 16),
                      const SizedBox(height: 8),
                      ShimmerWidget(
                        width: double.infinity,
                        height: 12,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      const SizedBox(height: 6),
                      ShimmerWidget(
                        width: 200,
                        height: 12,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      const SizedBox(height: 12),
                      const ShimmerWidget(width: 150, height: 12),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  children: [
                    const ShimmerWidget(
                      width: 48,
                      height: 48,
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                    ),
                    const SizedBox(height: 16),
                    const ShimmerWidget(width: 32, height: 32),
                    const SizedBox(height: 4),
                    const ShimmerWidget(width: 30, height: 12),
                    const SizedBox(height: 16),
                    const ShimmerWidget(width: 32, height: 32),
                    const SizedBox(height: 4),
                    const ShimmerWidget(width: 30, height: 12),
                    const SizedBox(height: 16),
                    const ShimmerWidget(width: 32, height: 32),
                    const SizedBox(height: 4),
                    const ShimmerWidget(width: 30, height: 12),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
