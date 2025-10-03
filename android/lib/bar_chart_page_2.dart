import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarChartPageTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Traditional Bar Chart")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BarChart(
          BarChartData(
            borderData: FlBorderData(show: false),
            gridData: FlGridData(show: false),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const style = TextStyle(fontSize: 12, fontWeight: FontWeight.bold);
                    switch (value.toInt()) {
                      case 0:
                        return Text("Mon", style: style);
                      case 1:
                        return Text("Tue", style: style);
                      case 2:
                        return Text("Wed", style: style);
                      case 3:
                        return Text("Thu", style: style);
                      case 4:
                        return Text("Fri", style: style);
                    }
                    return const Text("");
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true, reservedSize: 28),
              ),
              rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            barGroups: [
              BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue, width: 20)]),
              BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: Colors.green, width: 20)]),
              BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: Colors.orange, width: 20)]),
              BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.red, width: 20)]),
              BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 13, color: Colors.purple, width: 20)]),
            ],
          ),
        ),
      ),
    );
  }
}
