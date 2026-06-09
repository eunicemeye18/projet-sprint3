void main() {
  // Nous créons 4 listes simples indépendantes et strictement typées
  List<String> catalogueIds = ["ART-01", "ART-02", "ART-03"];
  List<String> catalogueNoms = ["Chaussures", "Sac", "Gourde"];
  List<int> cataloguePrix = [45000, 25000, 12000];
  List<bool> catalogueStock = [true, true, false];

  print("--- ARTICLES EN STOCK ---");

  // La boucle for classique compte de 0 à 2 (taille des listes)
  for (int i = 0; i < catalogueNoms.length; i++) {
    
    // On vérifie le stock à la case numéro 'i'
    if (catalogueStock[i] == true) {
      
      // On récupère le nom et le prix correspondants à la même case 'i'
      String nom = catalogueNoms[i];
      int prix = cataloguePrix[i];
      
      print("Produit : $nom - Prix : $prix FCFA");
    }
  }
}
