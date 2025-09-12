import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_filter_section.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_box.dart';

class ChildCollectionPage extends StatefulWidget {
  const ChildCollectionPage({super.key});

  @override
  State<ChildCollectionPage> createState() => _ChildCollectionPageState();
}

class _ChildCollectionPageState extends State<ChildCollectionPage> {
  int _selectedFilterIndex = 0;
  String? _selectedBank;

  final List<Map<String, dynamic>> collectionItems = [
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

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            MissionFilterSection(
              selectedIndex: _selectedFilterIndex,
              onSelect: (index) {
                setState(() {
                  _selectedFilterIndex = index;
                });
              },
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final itemIndex = index ~/ 2;
                    if (index.isEven) {
                      final item = collectionItems[itemIndex];
                      return CollectionBoxItem(
                        name: item['name'] as String,
                        price: item['price'] as int,
                        saved: item['saved'] as int,
                        image: item['image'] as String,
                      );
                    }
                    return const SizedBox(height: 16); // Separator
                  },
                  childCount: collectionItems.isEmpty ? 0 : collectionItems.length * 2 - 1,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
