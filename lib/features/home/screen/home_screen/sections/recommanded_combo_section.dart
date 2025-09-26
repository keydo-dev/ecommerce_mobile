part of '../home_screen.dart';

class RecommandedComboSection extends StatelessWidget {
  const RecommandedComboSection({super.key});

  @override
  Widget build(BuildContext context) {
    final fruits = [
      Fruit(
        imagePath: 'assets/images/apple_item.png',
        name: 'Apple',
        calories: '55 cal',
        price: '\$10.45',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
      Fruit(
        imagePath: 'assets/images/orange_item.png',
        name: 'Orange',
        calories: '75 cal',
        price: '\$14.75',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
      Fruit(
        imagePath: 'assets/images/capsicum_item.png',
        name: 'Capsicum',
        calories: '52 cal',
        price: '\$75.68',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
      Fruit(
        imagePath: 'assets/images/dragon_item.png',
        name: 'Dragon',
        calories: '69 cal',
        price: '\$45.35',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
      Fruit(
        imagePath: 'assets/images/apple_item.png',
        name: 'Orange',
        calories: '75 cal',
        price: '\$14.75',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
      Fruit(
        imagePath: 'assets/images/orange_item.png',
        name: 'Apple',
        calories: '85 cal',
        price: '\$10.45',
        unit: '/kg',
        backgroundColor: const Color(0xffF8F8F8),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Popular Fruits',
              style: TextStyle(
                color: MainColors.primaryColor,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'See all',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: fruits.length,
          itemBuilder: (context, index) {
            return FruitCard(fruit: fruits[index]);
          },
        ),
      ],
    );
  }
}
