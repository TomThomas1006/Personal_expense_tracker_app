// lib/features/transactions/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_bloc.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_event.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/home_page_state.dart';
import 'package:expense_tracker/features/transactions/presentation/widgets/transaction_list_item.dart';
import 'package:expense_tracker/features/transactions/presentation/screens/add_transaction_screen.dart';
import 'package:expense_tracker/core/constants/constants.dart'; // Import constants for colors
import 'package:fl_chart/fl_chart.dart'; // Import fl_chart
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter
import 'package:intl/intl.dart'; // Import intl for DateFormat

// final sl = GetIt.instance; // Not needed here as HomePageBloc is provided higher

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.transparent, // Make app bar transparent
        elevation: 0,
      ),
      extendBodyBehindAppBar: true, // Extend body behind app bar for background effect
      body: BlocBuilder<HomePageBloc, HomePageState>(
        builder: (context, state) {
          if (state is HomePageLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomePageLoaded) {
            return Stack(
              children: [
                // Gradient Background (rectangle_8)
                Container(
                  height: 312, // Corresponds to android:layout_height="312dp"
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Theme.of(context).colorScheme.primary.withOpacity(0.1), // Using primary color with opacity
                        Theme.of(context).colorScheme.primary.withOpacity(0.0), // Fading out
                      ],
                    ),
                  ),
                ),
                // Main Content Scrollable
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding, vertical: kToolbarHeight + kDefaultPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Account Balance
                      Text(
                        'Account Balance',
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onBackground.withOpacity(0.7),
                            ),
                      ),
                      const SizedBox(height: kSmallBorderRadius),
                      Text(
                        '\$${state.totalBalance.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onBackground,
                            ),
                      ),
                      const SizedBox(height: kDefaultPadding * 1.5),
                      // Income and Expenses Summary
                      Row(
                        children: [
                          Expanded(child: _buildSummaryCard(context, 'Income', state.totalIncome, kSuccessColor)),
                          const SizedBox(width: kDefaultPadding),
                          Expanded(child: _buildSummaryCard(context, 'Expenses', state.totalExpense, kErrorColor)),
                        ],
                      ),
                      const SizedBox(height: kDefaultPadding * 1.5),

                      // Line Chart
                      SizedBox(
                        width: double.infinity,
                        height: 200,
                        child: LineChart(
                          LineChartData(
                            minX: _getMinX(state.currentFilter), // Dynamic minX
                            maxX: _getMaxX(state.currentFilter), // Dynamic maxX
                            minY: 0,
                            maxY: _getMaxY(state.expensesChartData, state.incomesChartData), // Dynamic maxY
                            titlesData: FlTitlesData(
                              show: true,
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 30,
                                  getTitlesWidget: (value, meta) {
                                    String text;
                                    final now = DateTime.now();
                                    switch (state.currentFilter) {
                                      case ChartFilter.daily:
                                        text = DateFormat('MMM d').format(DateTime(now.year, now.month, value.toInt()));
                                        break;
                                      case ChartFilter.weekly:
                                        final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                        text = weekdays[value.toInt()];
                                        break;
                                      case ChartFilter.monthly:
                                        text = value.toInt().toString(); // Day of month
                                        break;
                                    }
                                    return SideTitleWidget(
                                      axisSide: meta.axisSide,
                                      space: 8.0,
                                      child: Text(text, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                    );
                                  },
                                ),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 50, // Increased reserved size
                                  getTitlesWidget: (value, meta) {
                                    return Text('\$${value.toInt()}', style: const TextStyle(color: Colors.grey, fontSize: 12));
                                  },
                                ),
                              ),
                              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            ),
                            gridData: FlGridData(show: false), // Hide grid lines
                            borderData: FlBorderData(show: false), // Hide border
                            lineBarsData: [
                              // Expenses Line
                              LineChartBarData(
                                spots: state.expensesChartData.entries.map((entry) {
                                  double xValue;
                                  switch (state.currentFilter) {
                                    case ChartFilter.daily:
                                      xValue = entry.key.day.toDouble(); // Use day of month
                                      break;
                                    case ChartFilter.weekly:
                                      xValue = entry.key.weekday.toDouble() - 1; // 0 for Monday, 6 for Sunday
                                      break;
                                    case ChartFilter.monthly:
                                      xValue = entry.key.day.toDouble(); // Use day of month
                                      break;
                                  }
                                  return FlSpot(xValue, entry.value);
                                }).toList(),
                                isCurved: true,
                                color: Colors.redAccent, // Red for expenses
                                barWidth: 4,
                                isStrokeCapRound: true,
                                dotData: const FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.redAccent.withOpacity(0.3),
                                      Colors.redAccent.withOpacity(0),
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                              // Incomes Line
                              LineChartBarData(
                                spots: state.incomesChartData.entries.map((entry) {
                                  double xValue;
                                  switch (state.currentFilter) {
                                    case ChartFilter.daily:
                                      xValue = entry.key.day.toDouble(); // Use day of month
                                      break;
                                    case ChartFilter.weekly:
                                      xValue = entry.key.weekday.toDouble() - 1; // 0 for Monday, 6 for Sunday
                                      break;
                                    case ChartFilter.monthly:
                                      xValue = entry.key.day.toDouble(); // Use day of month
                                      break;
                                  }
                                  return FlSpot(xValue, entry.value);
                                }).toList(),
                                isCurved: true,
                                color: Colors.green, // Green for incomes
                                barWidth: 4,
                                isStrokeCapRound: true,
                                dotData: const FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.green.withOpacity(0.3),
                                      Colors.green.withOpacity(0),
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: kDefaultPadding * 1.5),

                      // Filter Tabs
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
                              BlocProvider.of<HomePageBloc>(context).add(
                                ChangeChartFilter(newSelection.first),
                              );
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: kDefaultPadding * 1.5),

                      // Recent Transactions (card_transa repeated)
                      Text(
                        'Recent Transactions',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ) ??
                            const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: kDefaultPadding),
                      if (state.recentExpenses.isEmpty && state.recentIncomes.isEmpty)
                        const Center(child: Text('No transactions yet!')) // Display this when no transactions
                      else
                        Column(
                          children: [
                            ...state.recentExpenses.map((expense) => TransactionListItem(
                              title: expense.description,
                              category: expense.category,
                              amount: expense.amount,
                              date: expense.date,
                              isExpense: true,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddTransactionScreen(transaction: expense),
                                  ),
                                );
                              },
                            )).toList(),
                            ...state.recentIncomes.map((income) => TransactionListItem(
                              title: income.description,
                              category: income.category,
                              amount: income.amount,
                              date: income.date,
                              isExpense: false,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AddTransactionScreen(transaction: income),
                                  ),
                                );
                              },
                            )).toList(),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            );
          } else if (state is HomePageError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Welcome to Montra!')); // Initial state message
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddTransactionScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, double amount, Color color) {
    return Card(
      // CardTheme already provides default styling
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color)),
            const SizedBox(height: kSmallBorderRadius),
            Text(
              '\$${amount.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }

  double _getMinX(ChartFilter filter) {
    switch (filter) {
      case ChartFilter.daily:
        return DateTime.now().day.toDouble();
      case ChartFilter.weekly:
        return 0; // Monday
      case ChartFilter.monthly:
        return 1; // First day of month
    }
  }

  double _getMaxX(ChartFilter filter) {
    final now = DateTime.now();
    switch (filter) {
      case ChartFilter.daily:
        return now.day.toDouble();
      case ChartFilter.weekly:
        return 6; // Sunday
      case ChartFilter.monthly:
        return DateTime(now.year, now.month + 1, 0).day.toDouble(); // Last day of month
    }
  }

  double _getMaxY(Map<DateTime, double> expenses, Map<DateTime, double> incomes) {
    double max = 0;
    expenses.values.forEach((value) => max = max < value ? value : max);
    incomes.values.forEach((value) => max = max < value ? value : max);
    return max * 1.2; // Add some padding
  }
}

