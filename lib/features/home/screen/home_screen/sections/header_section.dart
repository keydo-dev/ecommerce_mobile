part of '../home_screen.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key, required this.name});

  final String? name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Daily\nGrocery Food',
              style: TextStyle(
                fontSize: 35,
                color: MainColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            InkWell(
              onTap: () {},
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 8,
                      color: MainColors.blackColor.withOpacity(0.1),
                    ),
                  ],
                  color: MainColors.whiteColor,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Color(0xffEEEEEE), width: 1),
                ),
                child: const Icon(
                  Icons.search,
                  size: 30,
                  color: MainColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 35),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              CategoryChip(text: "Fruits", isSelected: true),
              CategoryChip(text: "Fast-food"),
              CategoryChip(text: "Vegetables"),
              CategoryChip(text: "Pizza"),
              CategoryChip(text: "Drinks"),
            ],
          ),
        ),
      ],
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String text;
  final bool isSelected;

  const CategoryChip({super.key, required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? MainColors.primaryColor : Colors.grey[200],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
