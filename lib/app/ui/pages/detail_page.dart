// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/detail_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/rating_widget.dart';

class DetailPage extends GetView<DetailController> {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value && controller.product.value == null) {
          return const _DetailLoading();
        }

        if (controller.hasError.value && controller.product.value == null) {
          return _ErrorView(
            onRetry: () {
              final args = Get.arguments;
              if (args is Map<String, dynamic>) {
                controller.fetchDetail(args['id']);
              }
            },
          );
        }

        final product = controller.product.value;
        if (product == null) return const SizedBox.shrink();

        return _DetailContent(product: product, controller: controller);
      }),
    );
  }
}

class _DetailContent extends StatelessWidget {
  final Map<String, dynamic> product;
  final DetailController controller;

  const _DetailContent({required this.product, required this.controller});

  @override
  Widget build(BuildContext context) {
    final imageUrl = product['image']?['original'] ?? product['image']?['medium'];
    final title = product['title'] ?? 'Unknown';
    final rating = (product['rating']?['average'] as num?)?.toDouble();
    final category = List<String>.from(product['category'] ?? []);
    final summary = product['summary'] as String?;
    final status = product['status'] as String?;
    final premiered = product['premiered'] as String?;
    final network = product['network']?['title'] as String?;
    final language = product['language'] as String?;
    final runtime = product['runtime'] as int?;
    final type = product['type'] as String?;

    return CustomScrollView(
      slivers: [
        // Sliver AppBar with hero image
        SliverAppBar(
          expandedHeight: 420,
          pinned: true,
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          leading: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
            onPressed: () => Get.back(),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.surface,
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.surface,
                          child: const Icon(
                            Icons.broken_image_outlined,
                            color: AppColors.textHint,
                            size: 64,
                          ),
                        ),
                      )
                    : Container(
                        color: AppColors.surface,
                        child: const Center(
                          child: Icon(
                            Icons.tv,
                            color: AppColors.textHint,
                            size: 80,
                          ),
                        ),
                      ),
                // Gradient overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        AppColors.background.withOpacity(0.7),
                        AppColors.background,
                      ],
                      stops: const [0.0, 0.4, 0.75, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Content
        SliverToBoxAdapter(
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Rating & quick info
                  Row(
                    children: [
                      RatingWidget(rating: rating, size: 18),
                      const SizedBox(width: 16),
                      if (status != null) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: status == 'Running'
                                ? AppColors.success.withOpacity(0.2)
                                : AppColors.textHint.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: status == 'Running'
                                  ? AppColors.success.withOpacity(0.5)
                                  : AppColors.textHint.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                status == 'Running'
                                    ? Icons.circle
                                    : Icons.circle_outlined,
                                size: 8,
                                color: status == 'Running'
                                    ? AppColors.success
                                    : AppColors.textHint,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                status,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: status == 'Running'
                                      ? AppColors.success
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Meta info row
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      if (premiered != null)
                        _MetaChip(
                          icon: Icons.calendar_today_outlined,
                          label: premiered.substring(0, 4),
                        ),
                      if (runtime != null)
                        _MetaChip(
                          icon: Icons.schedule_outlined,
                          label: '$runtime min',
                        ),
                      if (language != null)
                        _MetaChip(
                          icon: Icons.language_outlined,
                          label: language,
                        ),
                      if (type != null)
                        _MetaChip(icon: Icons.theaters_outlined, label: type),
                      if (network != null)
                        _MetaChip(icon: Icons.tv_outlined, label: network),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // category
                  if (category.isNotEmpty) ...[
                    const Text(
                      'Genre',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: category
                          .map(
                            (genre) => Chip(
                              label: Text(genre),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Summary
                  const Text(
                    'Sinopsis',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    summary != null
                        ? summary.replaceAll(RegExp(r'<[^>]*>'), '').trim()
                        : 'Tidak ada deskripsi tersedia.',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Tombol Tonton + Ikon Favorit
                  Row(
                    children: [
                      // Tombol Tonton
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // Aksi tonton (bisa diisi logika nanti)
                              Get.snackbar(
                                'Segera Hadir',
                                'Fitur tonton akan segera tersedia!',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              size: 22,
                            ),
                            label: const Text(
                              'Tonton',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Tombol Favorit (ikon hati)
                      Obx(
                        () => Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: controller.isFavorite.value
                                ? AppColors.primary
                                : AppColors.card,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: controller.isFavorite.value
                                  ? AppColors.primary
                                  : AppColors.divider,
                            ),
                          ),
                          child: IconButton(
                            onPressed: controller.toggleFavorite,
                            icon: Icon(
                              controller.isFavorite.value
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: controller.isFavorite.value
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textHint),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      ],
    );
  }
}

class _DetailLoading extends StatelessWidget {
  const _DetailLoading();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // AppBar placeholder
        Container(
          height: 420,
          color: AppColors.surface,
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              4,
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  height: i == 0 ? 30 : 14,
                  width: i == 0
                      ? double.infinity
                      : [200.0, 150.0, double.infinity][i % 3],
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: AppColors.textHint, size: 64),
          const SizedBox(height: 16),
          const Text(
            'Gagal memuat detail',
            style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: onRetry, child: const Text('Coba Lagi')),
        ],
      ),
    );
  }
}
