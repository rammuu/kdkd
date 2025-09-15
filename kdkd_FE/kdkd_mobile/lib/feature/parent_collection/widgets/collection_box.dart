import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class CollectionBox extends StatelessWidget {
  const CollectionBox({super.key});

  @override
  Widget build(BuildContext context) {
    final collectionItems = [
      {
        'name': '자전거',
        'price': 150000,
        'saved': 75000,
        'image': 'assets/images/kids_duck.png',
      },
      {
        'name': '게임기',
        'price': 500000,
        'saved': 100000,
        'image': 'assets/images/kids_duck.png',
      },
      {
        'name': '운동화',
        'price': 120000,
        'saved': 110000,
        'image': 'assets/images/kids_duck.png',
      },
    ];

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36.0),
            child: Text(
              '모으기 상자',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: -1,
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 126.62,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 36),
              itemCount: collectionItems.length,
              itemBuilder: (context, index) {
                final item = collectionItems[index];
                return CollectionBoxItem(
                  onTap: () {
                    context.push(AppRoutes.parentCollectionDetail);
                  },
                  name: item['name'] as String,
                  price: item['price'] as int,
                  saved: item['saved'] as int,
                  image: item['image'] as String,
                );
              },
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

class CollectionBoxItem extends StatelessWidget {
  final String name;
  final int price;
  final int saved;
  final String image;
  final bool isHorizontal;
  final bool showProgress;
  final VoidCallback onTap;

  const CollectionBoxItem({
    super.key,
    required this.name,
    required this.price,
    required this.saved,
    required this.image,
    this.isHorizontal = true,
    this.showProgress = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = saved / price;
    final remaining = price - saved;

    return GestureDetector(
      onTap: onTap,
      //  () {
      //   context.push(AppRoutes.parentCollectionDetail);
      // },
      child: Container(
        width: 320,
        margin: isHorizontal
            ? const EdgeInsets.only(right: 8)
            : EdgeInsets.symmetric(
                horizontal: 36,
                vertical: 8,
              ),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  width: 44.43,
                  height: 18.88,
                  decoration: BoxDecoration(
                    color: AppColors.violet,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: const Text(
                      'D-7',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '목표금액 $price원 까지',
              style: const TextStyle(
                color: AppColors.black,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: -.5,
              ),
            ),
            const SizedBox(height: 4),
            const SizedBox(height: 4),
            Text(
              '$remaining 원 남았어요!',
              style: const TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
                letterSpacing: -.5,
              ),
            ),
            showProgress ? CustomProgressBar(value: .5) : SizedBox(),
          ],
        ),
      ),
    );
  }
}
