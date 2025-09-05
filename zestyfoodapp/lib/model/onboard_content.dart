// File: lib/model/onboard_content.dart
class OnBoardContent {
  String image;
  String title;
  String description;

  OnBoardContent({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnBoardContent> contents = [
  OnBoardContent(
    title: "Welcome to Zesty Foods",
    image: 'assets/images/delicious_food.png',
    description:
        "Discover delicious meals from your favorite restaurants, delivered fresh to your doorstep.",
  ),
  OnBoardContent(
    title: "Easy Ordering Process",
    image: 'assets/images/easy_payment.png',
    description:
        "Browse menus, customize your order, and track your delivery in real-time with just a few taps.",
  ),
  OnBoardContent(
    title: "Fast & Reliable Delivery",
    image: 'assets/images/quick_delivery.png',
    description:
        "Get your favorite food delivered quickly by our trusted delivery partners. Enjoy hot, fresh meals every time!",
  ),
];
