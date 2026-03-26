import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_project/models/urunler_model.dart';

class HomeScreen extends StatefulWidget {
  // StatefulWidget olmalı
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ProductModel? _products;
  List<Product> _productList = [];
  // isim düzeltildi
  void _loadData() async {
    print("LOAD DATA BASLADI");

    try {
      final dataString = await rootBundle.loadString('assets/files/data.json');
      print("DOSYA OKUNDU");

      final dataJson = jsonDecode(dataString);
      _products = ProductModel.fromJson(dataJson);
      _productList = _products!.products;
      setState(() {});
      print('JSON Loaded: $dataJson');
    } catch (e) {
      print('Error loading JSON: $e');
    }
  }

  void _filterData(int id) {
    _productList = _products!.products.where((p) => p.kategori == id).toList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    print("INITSTATE WORKED");
    _loadData();
  }

  void _resetFilter() {
    _productList = _products!.products;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    print("Build worked");
    return Scaffold(
      body: SafeArea(
        child: _products == null
            ? const Text('Loading...')
            : Column(
                children: [
                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: _resetFilter,
                    child: const Text("All Products"),
                  ),
                  catView(),
                  const SizedBox(height: 25),
                  Expanded(child: productView()),
                ],
              ),
      ),
    );
  }

  ListView productView() {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: _productList.length,
      itemBuilder: (context, index) {
        final Product product = _productList[index];
        return ListTile(
          leading: Image.network(
            product.resim,
            width: 50,
            height: 100,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.error),
          ),
          title: Text(product.isim),
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 10),
    );
  }

  Row catView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_products!.cats.length, (index) {
        final category = _products!.cats[index];
        return GestureDetector(
          onTap: () => _filterData(category.id),
          child: Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(category.isim),
          ),
        );
      }),
    );
  }
}
