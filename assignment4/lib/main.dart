import 'package:flutter/material.dart';

void main() {
  runApp(const PizzaApp());
}

class PizzaApp extends StatelessWidget {
  const PizzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pizza Menu',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const PizzaHome(),
    );
  }
}

class PizzaHome extends StatelessWidget {
  const PizzaHome({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> pizzas = [
      {
        'name': 'Pizza large meat',
        'available': 'Available',
        'rating': 5,
        'price': 13.0,
        'image': 'images/pizza1.jpg',
      },
      {
        'name': 'Pizza large Fish',
        'available': 'Available',
        'rating': 5,
        'price': 14.0,
        'image': 'images/pizza2.jpg',
      },
      {
        'name': 'Pizza Medium Fish',
        'available': 'Available',
        'rating': 5,
        'price': 11.0,
        'image': 'images/pizza1.jpg',
      },
      {
        'name': 'Pizza Large chicken',
        'available': 'Available',
        'rating': 5,
        'price': 15.0,
        'image': 'images/pizza2.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pizza Menu',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(50.0),
                bottomRight: Radius.circular(50.0),
              ),
              child: Image.asset(
                'images/pizza_banner.jpg',
                height: 250.0,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),

            // Pizza List
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: pizzas.map((pizza) {
                  return PizzaCard(
                    name: pizza['name'],
                    available: pizza['available'],
                    rating: pizza['rating'],
                    price: pizza['price'],
                    image: pizza['image'],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PizzaCard extends StatelessWidget {
  final String name;
  final String available;
  final int rating;
  final double price;
  final String image;

  const PizzaCard({
    super.key,
    required this.name,
    required this.available,
    required this.rating,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            // Pizza Image
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                image,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Pizza Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    available,
                    style: const TextStyle(color: Colors.green, fontSize: 16),
                  ),
                  Row(
                    children: List.generate(
                      rating,
                      (index) =>
                          const Icon(Icons.star, color: Colors.green, size: 14),
                    ),
                  ),
                ],
              ),
            ),

            // Price
            Text(
              '\$$price',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
