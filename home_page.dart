import 'package:flutter/material.dart';
import 'book.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
void _logout(BuildContext context) {
    Navigator.pushReplacementNamed(context, '/login');
}
  @override
  Widget build(BuildContext context) {
    final username = ModalRoute.of(context)!.settings.arguments as String?;

    return Scaffold(
      appBar: AppBar(
        title: Text("Selamat datang, $username"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: bookList.length,
        itemBuilder: (context, index) {
          final book = bookList[index];
          return Card(
            child: ListTile(
              leading: Image.asset(book.imageAsset, width: 50),
              title: Text(book.title),
              subtitle: Text(book.author),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(book: book),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}