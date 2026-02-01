import 'package:flutter/material.dart';

class AvailableProductsScreen extends StatefulWidget {
  const AvailableProductsScreen({super.key});

  @override
  State<AvailableProductsScreen> createState() =>
      _AvailableProductsScreenState();
}

class _AvailableProductsScreenState extends State<AvailableProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String selectedCategory = "All Products";
  String searchQuery = "";

  final List<Map<String, dynamic>> allProducts = [
    {
      "name": "Tomato",
      "category": "Vegetables",
      "price": "₹40/kg",
      "rating": 4.6,
      "reviews": 72,
      "image": "🍅",
    },
    {
      "name": "Carrot",
      "category": "Vegetables",
      "price": "₹35/kg",
      "rating": 4.8,
      "reviews": 90,
      "image": "🥕",
    },
    {
      "name": "Potato",
      "category": "Vegetables",
      "price": "₹30/kg",
      "rating": 4.4,
      "reviews": 64,
      "image": "🥔",
    },
    {
      "name": "Apple",
      "category": "Fruits",
      "price": "₹120/kg",
      "rating": 4.9,
      "reviews": 150,
      "image": "🍎",
    },
    {
      "name": "Banana",
      "category": "Fruits",
      "price": "₹50/dozen",
      "rating": 4.7,
      "reviews": 88,
      "image": "🍌",
    },
    {
      "name": "Mango",
      "category": "Fruits",
      "price": "₹100/kg",
      "rating": 4.9,
      "reviews": 200,
      "image": "🥭",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final categories = ["All Products", "Vegetables", "Fruits"];

    // Filter logic for category + search
    final filteredProducts = allProducts.where((product) {
      final matchesCategory = selectedCategory == "All Products" ||
          product["category"] == selectedCategory;
      final matchesSearch =
      product["name"].toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Available Products"),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // 🔍 Search bar
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
            ),
            const SizedBox(height: 12),

            // 🏷️ Category chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (_) {
                      setState(() => selectedCategory = category);
                    },
                    selectedColor: Colors.green[100],
                    labelStyle: TextStyle(
                      color: selectedCategory == category
                          ? Colors.green[800]
                          : Colors.black,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // 🧺 Product grid
            Expanded(
              child: filteredProducts.isEmpty
                  ? const Center(
                child: Text(
                  "No products found 😕",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
                  : GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return ProductCard(product: product);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Reusable Product Card widget
class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                product["image"],
                style: const TextStyle(fontSize: 40),
              ),
            ),
            const SizedBox(height: 6),

            Text(
              product["name"],
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 4),

            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  "${product["rating"]} (${product["reviews"]})",
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            const Spacer(),

            Text(
              product["price"],
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 8),

            // 🛒 Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.add_shopping_cart, size: 18),
                    label: const Text("Add", style: TextStyle(fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.green),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Book",
                      style: TextStyle(fontSize: 13, color: Colors.green),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
