import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingWidget extends StatelessWidget {
  final double? rating;
  final double size;
  final bool showLabel;

  const RatingWidget({
    super.key,
    required this.rating,
    this.size = 16,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          rating != null ? Icons.star_rounded : Icons.star_border_rounded,
          color: rating != null ? AppColors.star : AppColors.textHint,
          size: size,
        ),
        const SizedBox(width: 4),
        Text(
          rating != null ? rating!.toStringAsFixed(1) : 'N/A',
          style: TextStyle(
            color: rating != null ? AppColors.textPrimary : AppColors.textHint,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.85,
          ),
        ),
        if (showLabel && rating != null) ...[
          Text(
            '/',
            style: TextStyle(
              color: AppColors.textHint,
              fontSize: size * 0.7,
            ),
          ),
        ],
      ],
    );
  }
}
