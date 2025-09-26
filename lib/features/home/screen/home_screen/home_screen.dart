import 'package:ecommerce_mobile/preference/color.dart';
import 'package:ecommerce_mobile/preference/custom_icons.dart';
import 'package:ecommerce_mobile/features/features.dart';
import 'package:flutter/material.dart';

part 'sections/header_section.dart';
part 'sections/recommanded_combo_section.dart';
part 'sections/filtered_item_section.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.name});

  final String? name;

  final List<String> category = [
    'Hottest',
    'Popular',
    'Top',
    'Most Liked',
    'Recently Added',
    'Newest',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
        children: [
          HeaderSection(name: name),
          const SizedBox(height: 35),
          RecommandedComboSection(),
          const SizedBox(height: 60),
          FilteredItemSection(category: category),
        ],
      ),
    );
  }
}
