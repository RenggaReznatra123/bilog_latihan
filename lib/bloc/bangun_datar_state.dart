abstract class BangunDatarState {}

class BangunDatarInitial extends BangunDatarState {}

class BangunDatarLuas extends BangunDatarState {
  final double luas;

  BangunDatarLuas(this.luas);
}

class BangunDatarKeliling extends BangunDatarState {
  final double keliling;

  BangunDatarKeliling(this.keliling);
}
