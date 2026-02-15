/// DASHBOARD SECTION
library;

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'stock.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);
  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  // Sample data - replace with API calls
  List<BarChartGroupData> stockData = [];

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() {
      stockData = [
        BarChartGroupData(
          x: 0,
          barRods: [BarChartRodData(toY: 85, color: Colors.green, width: 20)],
        ),
        BarChartGroupData(
          x: 1,
          barRods: [BarChartRodData(toY: 72, color: Colors.orange, width: 20)],
        ),
        BarChartGroupData(
          x: 2,
          barRods: [BarChartRodData(toY: 92, color: Colors.blue, width: 20)],
        ),
        BarChartGroupData(
          x: 3,
          barRods: [BarChartRodData(toY: 68, color: Colors.red, width: 20)],
        ),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF7CD35C),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadDashboardData,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stock Status Cards
            Row(
              children: [
                Expanded(
                  child: StockCard(
                    title: 'Rice',
                    level: 85,
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StockCard(
                    title: 'Wheat',
                    level: 72,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: StockCard(
                    title: 'Sugar',
                    level: 92,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: StockCard(title: 'Oil', level: 68, color: Colors.red),
                ),
              ],
            ),

            SizedBox(height: 24),
            // Charts
            Container(
              height: 250,
              padding: EdgeInsets.all(16),
              child: BarChart(
                BarChartData(
                  barGroups: stockData,
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const style = TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          );
                          switch (value.toInt()) {
                            case 0:
                              return Text('Rice', style: style);
                            case 1:
                              return Text('Wheat', style: style);
                            case 2:
                              return Text('Sugar', style: style);
                            case 3:
                              return Text('Oil', style: style);
                            default:
                              return Text('', style: style);
                          }
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (group) => Colors.blueGrey,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        String item;
                        switch (group.x.toInt()) {
                          case 0:
                            item = 'Rice';
                            break;
                          case 1:
                            item = 'Wheat';
                            break;
                          case 2:
                            item = 'Sugar';
                            break;
                          case 3:
                            item = 'Oil';
                            break;
                          default:
                            item = '';
                        }
                        return BarTooltipItem(
                          '$item\n${rod.toY.toStringAsFixed(0)}%',
                          TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 24),
            // Next Distribution Schedule
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Next Distribution',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Table(
                      children: [
                        TableRow(
                          children: [
                            Text(
                              'Date',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Time',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Status',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Text('15 Feb 2026'),
                            Text('09:00 AM'),
                            Chip(
                              label: Text('Booked'),
                              backgroundColor: Colors.green,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
