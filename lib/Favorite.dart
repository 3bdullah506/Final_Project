import 'package:flutter/material.dart';
import 'Home.dart'; // للوصول إلى قائمة favoriteBooks

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  _FavoriteState createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // جعل العرض من اليمين لليسار
      child: Scaffold(
        appBar: AppBar(
          title: Text("❤️ المفضلة"),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 26, 123, 115),
        ),
        body: favoriteBooks.isEmpty
            ? Center(
                child: Text(
                  "الكتب المفضلة ستظهر هنا",
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: favoriteBooks.length,
                itemBuilder: (context, index) {
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 16),
                    child: ListTile(
                      title: Text(
                        favoriteBooks[index],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            favoriteBooks.removeAt(index); // حذف الكتاب
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
        backgroundColor: const Color.fromARGB(153, 230, 230, 231),
      ),
    );
  }
}
