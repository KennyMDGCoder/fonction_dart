String transformerChaine(String texte) {
  List<String> chiffres = [];
  for (int i = 0; i < texte.length; i++) {
    if (RegExp(r'[0-9]').hasMatch(texte[i])) {
      chiffres.add(texte[i]);
    }
  }
  chiffres = chiffres.reversed.toList();

  StringBuffer resultat = StringBuffer();
  int indexChiffre = 0;

  for (int i = 0; i < texte.length; i++) {
    String char = texte[i];
    if (RegExp(r'[a-z]').hasMatch(char)) {
      resultat.write(char.toUpperCase());
    } else if (RegExp(r'[A-Z]').hasMatch(char)) {
      resultat.write(char.toLowerCase());
    } else if (RegExp(r'[0-9]').hasMatch(char)) {
      resultat.write(chiffres[indexChiffre]);
      indexChiffre++;
    } else {
      resultat.write(char);
    }
  }
  return resultat.toString();
}

void main() {
  String test = "a1b2C3d4E5";
  String resultat = transformerChaine(test);
  print("Original: $test");
  print("Transformé: $resultat");
}