import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, 
      child: Scaffold(
      appBar: AppBar(title: Text("🔍 البحث"),centerTitle: true,
            backgroundColor: const Color.fromARGB(255, 26, 123, 115),),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "ابحث عن كتاب...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 20),
            Text("نتائج البحث ستظهر هنا"),
          ],
        ),
      ),
      backgroundColor: const Color.fromARGB(153, 230, 230, 231),

    ));
  }
}
