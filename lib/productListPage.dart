
import 'package:control22/productDetailPage.dart';
import 'package:flutter/material.dart';

class ProductListPage extends StatelessWidget {
  final List<Map<String, String>> products = List.generate(
    10,
    (i) => {
      'title': 'Товар ${i + 1}',
      'desc': 'Описание товара ${i + 1}',
   
    },
  );


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Каталог')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            child: ListTile(
              leading:CircleAvatar(
                child: Icon(Icons.shopping_bag),
              ),
              
            
              title: Text(item['title']!),
              
               
        
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(
                      title: item['title']!,
                      desc: item['desc']!,
                     
                    ),
                  ),
                );
              },
          
            ),
            );
        }
          )
    );
        }
      
  }

