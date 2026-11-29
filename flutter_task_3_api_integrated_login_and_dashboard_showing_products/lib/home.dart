import 'package:flutter/material.dart';
import 'package:flutter_task_3_api_integrated_login_and_dashboard_showing_products/apiservice.dart';
import 'package:flutter_task_3_api_integrated_login_and_dashboard_showing_products/product.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Product> product = [];
  Future<void> _fetchProducts() async {
    try {
      final items = await Apiservice.getProduct();
      if (!mounted) return;
      setState(() {
        product = items;
      });
    } catch (e) {
      if (!mounted) return;
    }
  }

  @override
  void initState(){
    super.initState();
    _fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.shopping_bag),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Shop Easy',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Shop smart! live bettwer',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.shopping_bag),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Special Offer',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Up to 50% off',
                            style: TextStyle(
                              color: Colors.purple,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.shopping_cart, size: 64, color: Colors.purple),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 40,
                ),
                itemCount: product.length,
                itemBuilder: (BuildContext context, int index) {
                  final productt = product[index];
                  return Card(
                    child: ListTile(
                      leading: Image.network(
                        productt.imgUrl,
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                      title: Text(productt.title, maxLines: 1),
                      subtitle: Text(productt.description, maxLines: 2),
                      trailing: Text(productt.price.toString()),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
