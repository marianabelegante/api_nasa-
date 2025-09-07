import 'package:flutter/material.dart';
import 'feed_tab.dart';
import 'lookup_tab.dart';
import 'browse_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("NASA NEOs"),
        bottom: TabBar(
          controller: _controller,
          tabs: const [
            Tab(text: "Feed"),
            Tab(text: "Lookup"),
            Tab(text: "Browse"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: const [
          FeedTab(),
          LookupTab(),
          BrowseTab(),
        ],
      ),
    );
  }
}
