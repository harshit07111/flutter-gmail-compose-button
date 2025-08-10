import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: GmailButtonScroll()),
  );
}

class GmailButtonScroll extends StatefulWidget {
  const GmailButtonScroll({super.key});

  @override
  GmailButtonScrollState createState() => GmailButtonScrollState();
}

class GmailButtonScrollState extends State<GmailButtonScroll> {
  final ScrollController _scrollController = ScrollController();
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
        if (_isExpanded) {
          setState(() {
            _isExpanded = false;
          });
        }
      } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
        if (!_isExpanded) {
          setState(() {
            _isExpanded = true;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gmail Compose Button")),
      body: ListView.builder(
        itemCount: 40,
        controller: _scrollController,
        itemBuilder:
            (context, index) => ListTile(
              leading: const Icon(Icons.email),
              title: Text("Email Subject $index"),
              subtitle: const Text("This is a sample email preview"),
            ),
      ),
      floatingActionButton: AnimatedContainer(
        duration: Duration(microseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: _isExpanded ? 16 : 0),
        child: FloatingActionButton.extended(
          onPressed: () {},
          label: _isExpanded ? Text("Compose") : SizedBox.shrink(),
          icon: Icon(Icons.edit),
          isExtended: _isExpanded,
        ),
      ),
    );
  }
}
