import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testproject/controllers/authcontroller.dart';
import 'package:testproject/models/products.dart';
import 'package:testproject/views/marketplace/widget/marketplace_widgets.dart';

class MarketplaceScreen extends StatelessWidget {
  final AuthController auth = Get.find();

  MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 10,),
            _buildCategories(),
            SizedBox(height: 10,),
            _buildWhatsNew(context),
             SizedBox(height: 10,),
            _buildFeaturedProducts(),
            const SizedBox(height: 60), 
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _buildGradientFab(),
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 284,
      child: Stack(
        children: [
          Positioned.fill(child: Image.asset("assets/images/topbg.png", fit: BoxFit.cover)),
          Positioned.fill(child: Container(color: const Color(0xff0f172a).withOpacity(0.3))),
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: ClipOval(child: Image.asset("assets/images/user.png", fit: BoxFit.cover, width: 40, height: 40)),
                    ),
                    const SizedBox(width: 10),
                    Obx(() => Text(
                          auth.currentUser.value,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        )),
                    const Spacer(),
                    const Icon(Icons.notifications_none, color: Colors.white),
                    const SizedBox(width: 15),
                    _buildCartIcon(),
                    const SizedBox(width: 15),
                    const Icon(Icons.grid_view, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 25),
                Container(
                  height: 50,
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(15)),
                  child: const TextField(
                    decoration: InputDecoration(
                        hintText: "Search Products",
                        prefixIcon: Icon(Icons.search),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14)),
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const Expanded(
                      flex: 3,
                      child: Text("Unlock Peak Performance with\nthe perfect Lubricant Oils",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600, height: 1.4)),
                    ),
                    Expanded(
                      flex: 1,
                      child: Image.asset("assets/images/GasolineBottle.png", height: 80, fit: BoxFit.contain),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartIcon() {
    return Stack(
      children: const [
        Icon(Icons.shopping_cart_outlined, color: Colors.white),
        Positioned(
          right: 0,
          child: CircleAvatar(radius: 7, backgroundColor: Colors.red, child: Text("1", style: TextStyle(fontSize: 8, color: Colors.white))),
        ),
      ],
    );
  }

  // --- CATEGORIES SECTION ---
  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          CategoryItem(name: "Cars", imagePath: "assets/images/cars.png"),
          CategoryItem(name: "Bikes", imagePath: "assets/images/bikes.png"),
          CategoryItem(name: "CNG", imagePath: "assets/images/cng.png"),
          CategoryItem(name: "Truck &\nBuses", imagePath: "assets/images/truckBus.png"),
        ],
      ),
    );
  }

  // --- WHAT'S NEW SECTION ---
  Widget _buildWhatsNew(BuildContext context) {
    final List<String> banners = ["assets/images/elf-banner3.png", "assets/images/elf-banner1.png"];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Text("What's New", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            scrollDirection: Axis.horizontal,
            itemCount: banners.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) => Container(
              width: MediaQuery.of(context).size.width * 0.8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(image: AssetImage(banners[index]), fit: BoxFit.fill),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- FEATURED PRODUCTS SECTION ---
  Widget _buildFeaturedProducts() {
    final List<Product> products = [
      Product("PIAA Air Filter\nPT108", "assets/images/product1.png"),
      Product("PIAA Oil Filter\nZ8M", "assets/images/product2.png"),
      Product("PIAA Air Filter\nPT83", "assets/images/product3.png"),
      Product("PIAA Air Filter\nPT108", "assets/images/product1.png"),
      Product("PIAA Oil Filter\nZ8M", "assets/images/product2.png"),
      Product("PIAA Air Filter\nPT83", "assets/images/product3.png"),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Featured Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, childAspectRatio: 0.72, crossAxisSpacing: 10, mainAxisSpacing: 10),
            itemBuilder: (context, index) => ProductCard(product: products[index]),
          ),
        ],
      ),
    );
  }

  // --- CUSTOM BOTTOM BAR WIDGETS ---
  Widget _buildGradientFab() {
    return Container(
      height: 75,
      width: 75,
      padding: const EdgeInsets.all(6),
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFD31D45), Color(0xFF1E3A8A)]),
        ),
        child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 35),
      ),
    );
  }

  Widget _buildBottomAppBar() {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        child: BottomAppBar(
          height: 90,
          color: const Color(0xFFF1F8FF),
          notchMargin: 10,
          shape: const CircularNotchedRectangle(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.storefront, "Marketplace", isActive: true),
              _navItem(Icons.settings_suggest_outlined, "Services"),
              const SizedBox(width: 40), // Space for notched FAB
              _navItem(Icons.add_ic_call_sharp, "Roadside\nassistance"),
              _navItem(Icons.person_outline, "Profile", onTap: () => auth.logout()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, {bool isActive = false, VoidCallback? onTap}) {
    final Color color = isActive ? const Color(0xFF004AAD) : const Color(0xFF444444);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 4),
            Text(label,
                textAlign: TextAlign.center,
                style: TextStyle(color: color, fontSize: 10, fontWeight: isActive ? FontWeight.bold : FontWeight.w500, height: 1.1)),
          ],
        ),
      ),
    );
  }
}