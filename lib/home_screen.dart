import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:task_app/dish_detail.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController carouselController = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> categoryData = [
    {
      "title": "Protein Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.orange.shade100,
      "textColor": Colors.orange.shade800,
      "items": "15+ Varieties",
      "description": "High-protein muscle fuel bowls",
    },
    {
      "title": "Buddha Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.brown.shade100,
      "textColor": Colors.brown.shade800,
      "items": "12+ Combinations",
      "description": "Balanced plant-based meals",
    },
    {
      "title": "Grain Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.red.shade100,
      "textColor": Colors.red.shade800,
      "items": "18+ Options",
      "description": "Quinoa, rice & ancient grains",
    },
    {
      "title": "Acai Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.pink.shade100,
      "textColor": Colors.pink.shade800,
      "items": "10+ Flavors",
      "description": "Fresh fruit & superfood bowls",
    },
    {
      "title": "Salad Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.green.shade100,
      "textColor": Colors.green.shade800,
      "items": "20+ Creations",
      "description": "Fresh greens & healthy toppings",
    },
    {
      "title": "Asian Bowls",
      "image": "assets/images/bowl.png",
      "color": Colors.purple.shade100,
      "textColor": Colors.purple.shade800,
      "items": "14+ Recipes",
      "description": "Buddha, poke & rice bowls",
    },
  ];
  final List<Map<String, dynamic>> carouselItems = [
    {
      "title": "Book Your",
      "highlight": "Lunch/Dinner",
      "subtitle": "Now & Own 2025",
      "description":
          "Enjoy exclusive dining experiences with our top restaurants.",
      "buttonText": "Subscribe Now",
      "image": "assets/images/bowl.png",

      "color": const Color(0xFF03954e),
    },
    {
      "title": "Plan Your",
      "highlight": "Weekend Getaway",
      "subtitle": "With Special Offers",
      "description": "Discover amazing weekend stays at discounted rates.",
      "buttonText": "Explore Now",
      "image": "assets/images/bowl.png",
      "color": const Color(0xFF0A7E8C),
    },
    {
      "title": "Enjoy Your",
      "highlight": "Coffee Moments",
      "subtitle": "Every Morning",
      "description": "Start your day right with our premium coffee selection.",
      "buttonText": "Order Now",
      "image": "assets/images/bowl.png",

      "color": const Color(0xFFB76E79),
    },
  ];

  void navigateToDishDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DishDetails()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF136E7E),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(
                            Icons.location_on,
                            color: Colors.white,
                            size: 24,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Dubai",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'FontMain',
                              fontSize: 18,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: const Text(
                          "United Arab Emirates",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'FontMain',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.black26,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 25,
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CarouselSlider(
                          carouselController: CarouselSliderController(),
                          options: CarouselOptions(
                            height: 285,
                            enlargeCenterPage: true,
                            autoPlay: true,
                            aspectRatio: 16 / 9,
                            enableInfiniteScroll: true,
                            autoPlayAnimationDuration: const Duration(
                              milliseconds: 500,
                            ),
                            viewportFraction: 1,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                          ),
                          items: carouselItems.map((item) {
                            return Builder(
                              builder: (BuildContext context) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: item["color"],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.all(20),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              item["title"],
                                              style: const TextStyle(
                                                fontFamily: 'FontMain',
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 18,
                                              ),
                                            ),
                                            Text(
                                              item["highlight"],
                                              style: const TextStyle(
                                                color: Colors.amber,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                fontFamily: 'FontMain',
                                              ),
                                            ),
                                            Text(
                                              item["subtitle"],
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontFamily: 'FontMain',
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              item["description"],
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 13,
                                                fontFamily: 'FontMain',
                                              ),
                                            ),

                                            ElevatedButton(
                                              onPressed: () {},
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.amber,
                                                foregroundColor: Colors.black,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 10,
                                                    ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                              ),
                                              child: Text(
                                                item["buttonText"] ?? "",
                                                style: TextStyle(
                                                  fontFamily: 'FontMain',
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      //    const SizedBox(width: 5),
                                      Expanded(
                                        flex: 2,
                                        child: Image.asset(
                                          item["image"],
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 20),
                        Center(
                          child: AnimatedSmoothIndicator(
                            activeIndex: _currentIndex,
                            count: carouselItems.length,
                            effect: const ScrollingDotsEffect(
                              dotColor: Colors.grey,
                              dotWidth: 5,
                              dotHeight: 5,
                              activeDotColor: Colors.black,
                              paintStyle: PaintingStyle.stroke,
                              strokeWidth: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        CarouselSlider(
                          options: CarouselOptions(
                            height: 70,
                            autoPlay: true,
                            aspectRatio: 16 / 9,
                            autoPlayCurve: Curves.fastOutSlowIn,
                            enableInfiniteScroll: true,
                            autoPlayAnimationDuration: const Duration(
                              milliseconds: 800,
                            ),
                            viewportFraction: 1,
                          ),
                          items: [
                            Builder(
                              builder: (BuildContext context) {
                                return Column(
                                  children: [
                                    Center(
                                      child: Text(
                                        "Refer A Friend &",
                                        style: TextStyle(
                                          fontFamily: 'FontMain',
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Divider(
                                            color: Colors.teal.shade300,
                                            thickness: 1.5,
                                            endIndent: 30,
                                          ),
                                        ),
                                        const Expanded(
                                          flex: 4,
                                          child: SizedBox(),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Divider(
                                            color: Colors.teal.shade300,
                                            thickness: 1.5,
                                            indent: 30,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.teal,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      child: Text(
                                        "Get a Flat AED 100 Off",
                                        style: TextStyle(
                                          fontFamily: 'FontMain',
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            Builder(
                              builder: (BuildContext context) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 5,
                                      height: 65,
                                      color: Colors.teal,
                                      margin: const EdgeInsets.only(right: 10),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: const [
                                          Text.rich(
                                            TextSpan(
                                              text: "Free Deliveries with ",
                                              style: TextStyle(
                                                fontFamily: 'FontMain',
                                                fontSize: 14,
                                                color: Colors.black87,
                                              ),
                                              children: [
                                                TextSpan(
                                                  text: "GOLD MEMBERSHIP",
                                                  style: TextStyle(
                                                    fontFamily: 'FontMain',
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xFF166A77),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(height: 2),
                                          Text(
                                            "to 10km from any location",
                                            style: TextStyle(
                                              fontFamily: 'FontMain',
                                              fontSize: 14,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF166A77),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.location_on,
                                        color: Colors.white,
                                        size: 25,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          "Whats On Your Mind ?",
                          style: TextStyle(
                            fontFamily: 'FontMain',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 350,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: categoryData.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 10),
                            itemBuilder: (context, index) {
                              final data = categoryData[index];

                              return GestureDetector(
                                onTap: () {
                                  navigateToDishDetails(context);
                                },
                                child: Container(
                                  width: 250,
                                  decoration: BoxDecoration(
                                    color: data["color"],
                                    borderRadius: BorderRadius.circular(15),

                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  "Most Popular",
                                                  style: TextStyle(
                                                    fontFamily: 'FontMain',
                                                    color:
                                                        data["textColor"]
                                                            as Color,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 10),

                                              Text(
                                                data["title"],
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                  fontFamily: 'FontMain',
                                                ),
                                              ),
                                              const SizedBox(height: 8),

                                              Text(
                                                data["items"],
                                                style: TextStyle(
                                                  fontFamily: 'FontMain',

                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              const SizedBox(height: 5),

                                              Text(
                                                data["description"],
                                                style: TextStyle(
                                                  fontFamily: 'FontMain',

                                                  fontSize: 12,
                                                ),
                                              ),

                                              const Spacer(),

                                              Image.asset(
                                                data["image"],
                                                fit: BoxFit.contain,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
