import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'halamanKeranjang.dart';
import 'model_keranjang.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ModelKeranjang(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Demo Provider",
      debugShowCheckedModeBanner: false,
      home: HalamanProduk(),
    );
  }
}

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Produk> products = [
      Produk("Spidol"),
      Produk("Crayon"),
      Produk("Kanvas"),
      Produk("Kuas"),
      Produk("Cat Air"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        backgroundColor: const Color.fromARGB(255, 92, 92, 214),

        actions: [
          Padding(
            padding: EdgeInsets.only(right: 30),
            child: Consumer<ModelKeranjang>(
              builder: (context, value, child) {
                return Badge(
                  label: Text('${value.totalItems}'),
                  isLabelVisible: value.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Halamankeranjang(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final produk = products[index];
          return Card(
            child: ListTile(
              title: Text(produk.nama),

              trailing: IconButton(
                onPressed: () {
                  Provider.of<ModelKeranjang>(
                    context,
                    listen: false,
                  ).add(produk);
                },
                icon: Icon(Icons.add_shopping_cart),
              ),
            ),
          );
        },
      ),
    );
  }
}
