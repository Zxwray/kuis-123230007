import 'package:flutter/material.dart';
import '/models/newsmodel.dart';

class DetailPage extends StatefulWidget {
  final NewsModel news;

  DetailPage({required this.news});

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _likes = false;
  final TextEditingController _qtyController = TextEditingController(text: "1");
  int totalLike = 0;

  @override
  void initState() {
    super.initState();
    totalLike = widget.news.likes;
  }

  void _calculateTotal() {
    setState(() {
      int qty = int.tryParse(_qtyController.text) ?? 1;
      totalLike = widget.news.likes + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Page"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.news.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.news.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      overflow: null,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(widget.news.description),
                  SizedBox(height: 8),

                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _likes = !_likes;
                            _calculateTotal();
                          });
                        },
                        child: Text(_likes ? '❤️' : '🖤'),
                      ),
                      SizedBox(width: 8),
                      Text("${totalLike} Likes"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
