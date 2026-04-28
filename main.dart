import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProductPage(),
  ));
}

class Product {
  String name;
  int price;
  String image;

  Product({
    required this.name,
    required this.price,
    required this.image,
  });
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final random = Random();

  String getRandomImage() {
    return "https://picsum.photos/200?random=${random.nextInt(1000)}";
  }

  List<Product> products = [
    Product(
      name: "Sendal",
      price: 50000,
      image: "data:image/jpeg;base64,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RAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQEREBERAREQERED/2Q==",
    ),
    Product(
      name: "baju",
      price: 30000,
      image: "data:image/jpeg;base64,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",
    ),
    Product(
      name: "cincin pandora ",
      price: 300000000,
      image: "data:image/webp;base64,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",
    ),
  ];

  void addProduct(Product product) {
    setState(() {
      products.add(product);
    });
  }

  void updateProduct(int index, Product product) {
    setState(() {
      products[index] = product;
    });
  }

  void deleteProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
  }

  void showForm({Product? product, int? index}) {
    TextEditingController nameController =
        TextEditingController(text: product?.name ?? "");

    TextEditingController priceController =
        TextEditingController(
            text: product != null ? product.price.toString() : "");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(product == null ? 'Tambah Product' : 'Update Product'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Nama Product"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: priceController,
                decoration: InputDecoration(labelText: "Harga Product"),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              child: Text("Simpan"),
              onPressed: () {
                final newProduct = Product(
                  name: nameController.text,
                  price: int.tryParse(priceController.text) ?? 0,
                  image: product?.image ?? getRandomImage(), // otomatis
                );

                if (product == null) {
                  addProduct(newProduct);
                } else {
                  updateProduct(index!, newProduct);
                }

                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD App Product"),
        backgroundColor: Colors.pink,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                children: [
                  // 🔥 GAMBAR BESAR
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      products[index].image,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 100,
                          color: Colors.grey[300],
                          child: Icon(Icons.broken_image),
                        );
                      },
                    ),
                  ),

                  SizedBox(width: 10),

                  // 🔥 TEXT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          products[index].name,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text("Rp ${products[index].price}"),
                      ],
                    ),
                  ),

                  // 🔥 BUTTON
                  Column(
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () =>
                            showForm(product: products[index], index: index),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteProduct(index),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}