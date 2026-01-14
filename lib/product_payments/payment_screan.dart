import 'package:flutter/material.dart';

class StockCounter extends StatefulWidget {
  const StockCounter({super.key});

  @override
  State<StockCounter> createState() => _StockCounterState();
}

class _StockCounterState extends State<StockCounter> {
  int stock = 1; // initial stock value

  void increaseStock() {
    setState(() {
      stock++;
    });
  }

  void decreaseStock() {
    if (stock > 1) {
      setState(() {
        stock--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Stock"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Available Stock",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  onPressed: decreaseStock,
                  icon: const Icon(Icons.remove_circle, size: 35),
                ),

                Text(
                  stock.toString(),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  onPressed: increaseStock,
                  icon: const Icon(Icons.add_circle, size: 35),
                ),
              ],
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                // later connect this with Firebase
                print("Updated stock: $stock");
              },
              child: const Text("Update Stock"),
            )
          ],
        ),
      ),
    );
  }
}