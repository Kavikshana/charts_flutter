import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarChartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bar Chart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    switch (value.toInt()) {
                      case 0:
                        return Text("Mon");
                      case 1:
                        return Text("Tue");
                      case 2:
                        return Text("Wed");
                      case 3:
                        return Text("Thu");
                      case 4:
                        return Text("Fri");
                    }
                    return Text("");
                  },
                ),
              ),
            ),
            barGroups: [
              BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue)]),
              BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: Colors.green)]),
              BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: Colors.orange)]),
              BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.red)]),
              BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 13, color: Colors.purple)]),
            ],
          ),
        ),
      ),
    );
  }
}
