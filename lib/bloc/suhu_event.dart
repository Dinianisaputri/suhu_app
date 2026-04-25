abstract class SuhuEvent {}

class ConvertSuhu extends SuhuEvent {
  final double nilai;
  ConvertSuhu(this.nilai);
}