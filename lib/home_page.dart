import 'package:first_flutter_app/book.dart';
import 'package:first_flutter_app/detail_page.dart';
import 'package:flutter/material.dart';

// Statelesswidget = jika kita mau bikin tampilan yang tidak terjadi yang namanya perubahan data(state)
class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BANNER
              Container(
                padding: const EdgeInsets.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Upgrade Your Skill\nUpgrade Your Life",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Image.asset("images/banner.png", width: 100),
                  ],
                ),
              ), // TEXT
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  "Book",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
              ), // LIST
              buildListBook(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildListBook(BuildContext context) {
    return ListView.builder(
      itemCount: listBook.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final book = listBook[index];
        return GestureDetector(
          onTap: () {
            final route = MaterialPageRoute(
              builder: (context) => DetailPage(book: book),
            );
            Navigator.push(context, route);
          },
          child: Container(
            width: double.infinity,
            height: 90,
            padding: const EdgeInsets.all(8.0),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(
                  color: Colors.grey,
                  offset: Offset(0.0, 0.1),
                  blurRadius: 6.0,
                ),
              ],
            ),
            child: Row(
              children: [
                // Image
                Image.asset(book.image, width: 64, height: 64), // Text
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 200,
                      child: Text(
                        book.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(book.categoryBook, style: TextStyle(fontSize: 20)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
