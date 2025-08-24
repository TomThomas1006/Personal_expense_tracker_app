part of 'summary_bloc.dart';

abstract class SummaryEvent extends Equatable {
  const SummaryEvent();

  @override
  List<Object> get props => [];
}

class GetSummaryData extends SummaryEvent {
  final ChartFilter filter;
  const GetSummaryData({this.filter = ChartFilter.daily});

  @override
  List<Object> get props => [filter];
}

class ChangeSummaryFilter extends SummaryEvent {
  final ChartFilter filter;

  const ChangeSummaryFilter(this.filter);

  @override
  List<Object> get props => [filter];
}
