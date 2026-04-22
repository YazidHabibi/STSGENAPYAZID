import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Projectsts extends StatefulWidget {
  const Projectsts({super.key});

  @override
  State<Projectsts> createState() => _ProjectstsState();
}

class _ProjectstsState extends State<Projectsts> {
  List data = [];
  bool isLoading = true;
  Future ambilData() async {
    var response = await http.get(Uri.parse('https://dummyjson.com/products'));

    if (response.statusCode == 200) {
      var hasil = jsonDecode(response.body);
      setState(() {
        data = hasil['products'];
        isLoading = false;
      });
    } else {
      throw Exception('gagal mengambil data');
    }
  }

  @override
  void initState() {
    super.initState();
    ambilData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('LOGO'),
        backgroundColor: Colors.brown.withOpacity(0.4),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Wrap(
              children: data.take(10).map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  child: Container(
                    width: 200,
                    // height: 220,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade400),
                    ),
                    child: Column(
                      spacing: 7,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: Image.network(item['images'][0]),
                        ),
                        Text(
                          item['title'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              item['price'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            SizedBox(width: 60, child: Spacer()),
                            Text("⭐ ${item['rating']}"),
                          ],
                        ),

                        Text(
                          "Stock: ${item['stock']}",
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
