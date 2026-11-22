import 'package:flutter/material.dart';

class Product {
  String name;
  String desc;
  double price;
  Product({required this.name, required this.desc, this.price = 0.0});
}

class ProductShow extends StatelessWidget {
  final List<Product> dummyproducts = [
    Product(name: 'Product1', desc: "Desc Of Product1", price: 150),
    Product(name: 'Product2', desc: "Desc Of Product2", price: 250),
    Product(name: 'Product3', desc: "Desc Of Product3", price: 350),
    Product(name: 'Product4', desc: "Desc Of Product4", price: 450),
  ];
  ProductShow({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dummyproducts.length,
      itemBuilder: (BuildContext context, int index) {
        final item = dummyproducts[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text("${index + 1}")),
            title: Text(item.name),
            subtitle: Text(item.desc),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Selected Product ${item.name}')),
              );
            },
          ),
        );
      },
    );
  }
}
