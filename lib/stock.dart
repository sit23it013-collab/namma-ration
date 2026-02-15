import 'package:flutter/material.dart';

class StockCard extends StatelessWidget {
  final String title;
  final double level;
  final Color color;

  const StockCard({
    Key? key,
    required this.title,
    required this.level,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(
              value: level / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
            SizedBox(height: 4),
            Text(
              '${level.toStringAsFixed(0)}%',
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class StockData {
  final String item;
  final double stockLevel;
  final Color color;

  StockData(this.item, this.stockLevel, this.color);
}
