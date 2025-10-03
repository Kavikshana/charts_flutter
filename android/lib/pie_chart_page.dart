import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieChartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pie Chart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: PieChart(
          PieChartData(
            sections: [
              PieChartSectionData(value: 40, color: Colors.green, title: "40%"),
              PieChartSectionData(value: 30, color: Colors.blue, title: "30%"),
              PieChartSectionData(value: 30, color: Colors.red, title: "30%"),
            ],
          ),
        ),
      ),
    );
  }
}
