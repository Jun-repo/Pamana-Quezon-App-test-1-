// lib/home_page.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get current date info
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('MMM dd, yyyy').format(now);
    int currentWeekday = now.weekday; // 1 = Mon, 7 = Sun

    // Sample item list
    final List<Map<String, dynamic>> items = [
      {
        'name': 'Microsoft Surface 4',
        'quantity': 80,
        'sku': 'UEPYMGDO',
        'priceRange': [1000.0, 1400.0],
      },
      {
        'name': 'Acer Nitro 5',
        'quantity': 75,
        'sku': 'OMCZHYYX',
        'priceRange': [1200.0, 1500.0],
      },
      {
        'name': 'Acer Nitro 5',
        'quantity': 15,
        'sku': 'IQHPVMSD',
        'priceRange': [650.0, 800.0],
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],

      // Floating Action Button (Center)
      floatingActionButton: const CircleAvatar(
        radius: 32,
        backgroundColor: Colors.white,
        child: Icon(Icons.qr_code_scanner, color: Colors.deepPurple, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // === TOP SECTION ===
              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage("assets/images/topbar_background.jpg"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Row: Profile + Notification
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 22,
                              backgroundImage: AssetImage(
                                "assets/images/avatar.png",
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Hello",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  "Oliver Thompson",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            IconButton(
                              onPressed: () {
                                // Handle notifications
                              },
                              icon: const Icon(
                                Icons.notifications_none,
                                color: Colors.black87,
                                size: 28,
                              ),
                            ),
                            Positioned(
                              right: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Text(
                                  "5", // notification count
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Blue Stats Card
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Today   $formattedDate",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              StatItem(value: "261", label: "Total"),
                              StatItem(value: "359", label: "Stock In"),
                              StatItem(value: "98", label: "Stock Out"),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Weekly Schedule Row
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 8,
                      ),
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(7, (index) {
                          // Weekdays list
                          final days = [
                            "Mon",
                            "Tue",
                            "Wed",
                            "Thu",
                            "Fri",
                            "Sat",
                            "Sun",
                          ];
                          final dayNum = now
                              .subtract(Duration(days: now.weekday - 1 - index))
                              .day;

                          bool isToday = (currentWeekday == index + 1);

                          return Column(
                            children: [
                              Text(
                                days[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isToday ? Colors.blue : Colors.black54,
                                  fontWeight: isToday
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              const SizedBox(height: 6),
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: isToday
                                    ? Colors.blue
                                    : Colors.grey[200],
                                child: Text(
                                  "$dayNum",
                                  style: TextStyle(
                                    color: isToday
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),

              // === ITEMS SECTION ===
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Items',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return ListTile(
                          leading: Image.asset(
                            'assets/images/${item['name'].toLowerCase().replaceAll(' ', '_')}.jpg',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item['name']),
                          subtitle: Text('SKU: ${item['sku']}'),
                          trailing: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('${item['quantity']}'),
                              Text(
                                '${item['priceRange'][0].toStringAsFixed(1)} - ${item['priceRange'][1].toStringAsFixed(1)}',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        // Handle Add Item action
                      },
                      child: const Text('+ Add item'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // Bottom Nav Bar with Center Gap
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.home, color: Colors.deepPurple),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.history, color: Colors.grey),
            ),
            const SizedBox(width: 40), // space for FAB
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.local_offer, color: Colors.grey),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.person, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Widgets ---

class StatItem extends StatelessWidget {
  final String value;
  final String label;

  const StatItem({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
