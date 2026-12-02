import 'package:flutter/material.dart';
import 'apiservice.dart';
import 'details.dart';
import 'product.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> product = [];
  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    try {
      final items = await Apiservice.getproduct();
      if (!mounted) return;
      setState(() {
        product = items;
      });
    } catch (e) {
      if (!mounted) return;
      debugPrint("Couldn't Get Products Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: TextStyle(
            color: Color.fromARGB(183, 0, 0, 0),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFEDE8D0),
      ),
      backgroundColor: Color(0xFF1F1A17),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              itemCount: product.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                final pro = product[index];
                return Card(
                  color: Color(0xFFEDE8D0),
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ProductDetailsPage(product:pro)));
                    },
                    leading: Image.network(
                      pro.imgUrl,
                      height: 44,
                      width: 44,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      pro.title,
                      style: TextStyle(
                        color: Color.fromARGB(183, 0, 0, 0),
                        fontSize: 20
                      ),
                    ),
                    subtitle: Text(
                      pro.description,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15
                      ),
                    ),
                    trailing: Text(
                      "${pro.price}\$",
                      style: TextStyle(
                        color: Color.fromARGB(183, 0, 0, 0)
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
