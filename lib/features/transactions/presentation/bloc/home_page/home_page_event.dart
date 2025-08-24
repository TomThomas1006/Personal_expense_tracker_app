import 'package:equatable/equatable.dart';
import 'package:expense_tracker/features/transactions/presentation/bloc/home_page/chart_filter.dart'; // Import ChartFilter

abstract class HomePageEvent extends Equatable {
  const HomePageEvent();

  @override
  List<Object> get props => [];
}

class GetHomePageData extends HomePageEvent {
  final ChartFilter? filter;
  const GetHomePageData({this.filter});

  @override
  List<Object> get props => [filter ?? ChartFilter.daily];
}

class ChangeChartFilter extends HomePageEvent {
  final ChartFilter filter;

  const ChangeChartFilter(this.filter);

  @override
  List<Object> get props => [filter];
}




