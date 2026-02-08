import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(title: Text('SliverAppBar'), pinned: true),

          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.all(16),
              height: 30,
              color: Colors.red,
              child: Center(child: Text('SliverToBoxAdapter')),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(childCount: 30, (
              context,
              index,
            ) {
              return Container(
                margin: EdgeInsets.all(16),
                color: Colors.blue,
                child: Center(child: Text('SliverList Item $index')),
              );
            }),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Custom view',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverGrid(
            delegate: SliverChildBuilderDelegate(childCount: 30, (
              context,
              index,
            ) {
              return Center(child: Text("aaaaaaaaaa"));
            }),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
          ),
        ],
      ),
    );
  }
}
