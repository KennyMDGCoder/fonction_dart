int maxDifferenceConsecutive(List<int> nombres) {
  if (nombres.length < 2) return 0;

  int maxDiff = 0;
  for (int i = 0; i < nombres.length - 1; i++) {
    int diff = (nombres[i] - nombres[i + 1]).abs();
    if (diff > maxDiff) {
      maxDiff = diff;
    }
  }
  return maxDiff;
}

void main() {
  List<int> nombres = [1, 5, 2, 10, 3];
  int resultat = maxDifferenceConsecutive(nombres);
  print("Liste: $nombres");
  print("Différence maximale consécutive: $resultat");
}