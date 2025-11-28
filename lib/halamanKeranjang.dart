import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'model_keranjang.dart';

class Halamankeranjang extends StatelessWidget {
  const Halamankeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Keranjang Anda")),
      body: Consumer<ModelKeranjang>(
        builder: (context, keranjang, child) {
          if (keranjang.items.isEmpty) {
            return Center(child: Text("Keranjang masih kosong"));
          }
          return ListView.builder(
            itemCount: keranjang.items.length,
            itemBuilder: (context, index) {
              final item = keranjang.items[index];
              return Card(
                child: ListTile(
                  title: Text(item.nama),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      keranjang.remove(item);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
