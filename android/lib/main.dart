import 'package:flutter/material.dart';
import 'bar_chart_page_2.dart';
import 'line_chart_page.dart';
import 'pie_chart_page.dart';
import 'bar_chart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Charts Web Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Charts Demo (Web)")),
      body: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LineChartPage()));
              },
              child: const Text("Line Chart"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => PieChartPage()));
              },
              child: const Text("Pie Chart"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => BarChartPage()));
              },
              child: const Text("Bar Chart"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => BarChartPageTwo()));
              },
              child: const Text("Bar Chart 2"),
            ),
          ],
        ),
      ),
    );
  }
}
