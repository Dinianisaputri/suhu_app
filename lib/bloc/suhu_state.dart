abstract class SuhuState {}

class SuhuInitial extends SuhuState {}

class SuhuResult extends SuhuState {
  final double hasil;
  SuhuResult(this.hasil);
}