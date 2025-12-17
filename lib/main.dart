import 'package:flutter/material.dart';
import 'package:uniqlo/Model/uniqlo.dart';
import 'package:uniqlo/Model/uniqlo_detail.dart';

void main() {
  runApp(const Alp());
}

class Alp extends StatelessWidget {
  const Alp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uniqlo Store',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      home: const MyHomePage(title: 'Uniqlo Store'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: ListView.builder(
          itemCount: Uniqlo.samples.length,
          itemBuilder: (BuildContext context, int index) {
            return buildRecipeCard(Uniqlo.samples[index]);
          },
        ),
      ),
    );
  }

  Widget buildRecipeCard(Uniqlo uniqlo) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UniqloDetail(item: uniqlo),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.all(10),
        child: Column(
          children: <Widget>[
            Image(
              image: AssetImage(uniqlo.imageUrl),
              width: 150,
              height: 200,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(uniqlo.imgLabel),
            ),
          ],
        ),
      ),
    );
  }
}