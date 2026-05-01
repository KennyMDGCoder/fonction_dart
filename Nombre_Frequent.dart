int trouverPlusFrequent(List<int> nombres) {
  if (nombres.isEmpty) throw ArgumentError('La liste ne peut pas être vide');

  Map<int, int> occurrences = {};
  for (var n in nombres) {
    occurrences[n] = (occurrences[n] ?? 0) + 1;
  }

  int plusFrequent = nombres[0];
  int maxOccurrences = 0;

  occurrences.forEach((nombre, count) {
    if (count > maxOccurrences) {
      maxOccurrences = count;
      plusFrequent = nombre;
    }
  });

  return plusFrequent;
}
void main() {
  List<int> maListe = [1, 3, 2, 3, 4, 1, 3, 5, 3];
  int resultat = trouverPlusFrequent(maListe);

  print('Le nombre le plus fréquent est : $resultat');
}
