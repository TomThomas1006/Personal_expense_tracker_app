// lib/features/summary/presentation/screens/summary_screen.dart
import 'package:flutter/material.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants
import 'package:fl_chart/fl_chart.dart'; // Import fl_chart
import 'package:flutter_bloc/flutter_bloc.dart'; // Import flutter_bloc
import 'package:expense_tracker/features/summary/presentation/bloc/summary_bloc.dart'; // Import SummaryBloc
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter enum

class SummaryScreen extends StatefulWidget { // Change to StatefulWidget
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> with SingleTickerProviderStateMixin { // Add SingleTickerProviderStateMixin
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: kDefaultAnimationDuration,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOut));

    _animationController.forward();

    // Dispatch event to load summary data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<SummaryBloc>(context).add(const GetSummaryData(filter: ChartFilter.daily));
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SlideTransition(
        position: _slideAnimation,
        child: BlocBuilder<SummaryBloc, SummaryState>(
          builder: (context, state) {
            if (state is SummaryLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SummaryLoaded) {
              return SingleChildScrollView( // Changed to SingleChildScrollView
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Overall Summary',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: kDefaultPadding),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(kDefaultPadding),
                        child: Column(
                          children: [
                            _buildSummaryRow(context, 'Total Income', state.totalIncome, kSuccessColor),
                            const Divider(),
                            _buildSummaryRow(context, 'Total Expenses', state.totalExpense, kErrorColor),
                            const Divider(),
                            _buildSummaryRow(context, 'Net Balance', state.netBalance, kPrimaryColor),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: kDefaultPadding * 2),
                    Center(
                      child: SegmentedButton<ChartFilter>(
                        segments: const <ButtonSegment<ChartFilter>>[
                          ButtonSegment<ChartFilter>(
                            value: ChartFilter.daily,
                            label: Text('Daily'),
                          ),
                          ButtonSegment<ChartFilter>(
                            value: ChartFilter.weekly,
                            label: Text('Weekly'),
                          ),
                          ButtonSegment<ChartFilter>(
                            value: ChartFilter.monthly,
                            label: Text('Monthly'),
                          ),
                        ],
                        selected: <ChartFilter>{state.currentFilter},
                        onSelectionChanged: (Set<ChartFilter> newSelection) {
                          if (newSelection.isNotEmpty) {
                            BlocProvider.of<SummaryBloc>(context).add(
                              ChangeSummaryFilter(newSelection.first),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: kDefaultPadding * 2),
                    Text(
                      'Expenses by Category',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: kDefaultPadding),
                    SizedBox(
                      height: 200,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(kDefaultPadding),
                          child: PieChart(
                            PieChartData(
                              sections: _buildPieChartSections(context, state.expensesByCategory),
                              sectionsSpace: 2,
                              centerSpaceRadius: 40,
                              borderData: FlBorderData(show: false),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: kDefaultPadding),
                    _buildLegend(context, state.expensesByCategory), // Add legend below pie chart
                  ],
                ),
              );
            } else if (state is SummaryError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const Center(child: Text('No Summary Data Available')); // Initial or other states
          },
        ),
      ),
    );
  }

  Widget _buildSummaryRow(BuildContext context, String title, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kSmallBorderRadius),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyLarge),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color),
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections(BuildContext context, Map<String, double> expensesByCategory) {
    final List<Color> pieColors = [
      Colors.blue.shade300,
      Colors.green.shade300,
      Colors.orange.shade300,
      Colors.purple.shade300,
      Colors.red.shade300,
      Colors.yellow.shade300,
    ];

    if (expensesByCategory.isEmpty) {
      return [
        PieChartSectionData(
          color: Colors.grey,
          value: 100,
          title: 'No Data',
          radius: 50,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          titlePositionPercentageOffset: 0.55,
        ),
      ];
    }

    return expensesByCategory.entries.toList().asMap().entries.map((entry) {
      int index = entry.key;
      MapEntry<String, double> data = entry.value;
      final double fontSize = 12;
      final Color color = pieColors[index % pieColors.length];

      return PieChartSectionData(
        color: color,
        value: data.value,
        title: '', // Remove title from pie chart sections
        radius: 50,
        titleStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        titlePositionPercentageOffset: 0.55,
      );
    }).toList();
  }

  Widget _buildLegend(BuildContext context, Map<String, double> expensesByCategory) {
    final List<Color> pieColors = [
      Colors.blue.shade300,
      Colors.green.shade300,
      Colors.orange.shade300,
      Colors.purple.shade300,
      Colors.red.shade300,
      Colors.yellow.shade300,
    ];

    if (expensesByCategory.isEmpty) {
      return const SizedBox.shrink(); // Don't show legend if no data
    }

    return Wrap(
      spacing: kDefaultPadding / 2,
      runSpacing: kDefaultPadding / 2,
      children: expensesByCategory.entries.toList().asMap().entries.map((entry) {
        int index = entry.key;
        MapEntry<String, double> data = entry.value;
        final Color color = pieColors[index % pieColors.length];

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              color: color,
            ),
            const SizedBox(width: kSmallBorderRadius),
            Text(
              '${data.key}: \$${data.value.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        );
      }).toList(),
    );
  }
}






