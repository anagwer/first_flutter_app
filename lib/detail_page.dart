import 'dart:ui';
import 'package:first_flutter_app/book.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({Key? key, required this.book}) : super(key: key);
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail")),
      body: ListView(
        children: [
          // IMAGE
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 3,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(book.image),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
              child: Center(child: Image.asset(book.image, width: 130)),
            ),
          ),
          // TITLE BOOK
          Container(
            margin: const EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: Text(
                book.name,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ), // BOOK INFO
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Info Rate bookInfo(book.rate.toString(), "Rating"), // info page bookInfo(book.page.toString(), "Page"), // info language bookInfo(book.language, "Language")
            ],
          ), // DESCRIPTION
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(book.description),
          ),
        ],
      ),
    );
  }

  Column bookInfo(String value, String bookType) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Text(
          bookType,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
