

import 'package:flutter/material.dart';

class ProductDetailPage extends StatefulWidget {
  final String title;
  final String desc;

  const ProductDetailPage({super.key, required this.title, required this.desc});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  
  bool change = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Информация о товаре')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.title),
            const SizedBox(height: 12),
            Text(widget.desc),
            
          
            
    
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                // 2. Меняем стиль в зависимости от состояния
                style: ElevatedButton.styleFrom(
                  backgroundColor: change ? const Color.fromARGB(255, 11, 197, 24) : const Color.fromARGB(255, 176, 194, 186),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // 3. Обновляем состояние через setState
                  setState(() {
                    change = !change;
                  });
                },
                // 4. Меняем текст в зависимости от состояния
                child: Text(change ? 'Добавлено в  избранном' : 'Добавить в избранное'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

