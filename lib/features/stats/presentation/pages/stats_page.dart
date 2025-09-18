import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/services/stats_service.dart';
import '../../../books/domain/entities/book.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final read    = StatsService.getBooksByStatus(BookStatus.read);
    final reading = StatsService.getBooksByStatus(BookStatus.reading);
    final toRead  = StatsService.getBooksByStatus(BookStatus.toRead);

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: Center(
        child: Column(
          children: [
            const Text('Répartition des statuts'),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: read.toDouble(),
                      color: Colors.green,
                      title: 'Lu',
                      radius: 40,
                    ),
                    PieChartSectionData(
                      value: reading.toDouble(),
                      color: Colors.orange,
                      title: 'En cours',
                      radius: 40,
                    ),
                    PieChartSectionData(
                      value: toRead.toDouble(),
                      color: Colors.blue,
                      title: 'À lire',
                      radius: 40,
                    ),
                  ],
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}