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
  
  // Une liste pour stocker les IDs commandés, une autre pour stocker les Quantités.
  List<String> panierIds = [];
  List<int> panierQuantites = [];

  // Un Set reste un ensemble simple de textes uniques (sans doublons)
  Set<String> codesPromo = {};

  // Ajouter des articles : on ajoute l'ID et la quantité aux mêmes positions
  panierIds.add("ART-01");
  panierQuantites.add(2); // Signifie : 2 fois l'article ART-01

  panierIds.add("ART-02");
  panierQuantites.add(1); // Signifie : 1 fois l'article ART-02

  // Ajout du code promo (le Set élimine les copies)
  codesPromo.add("FORGE10");
  codesPromo.add("FORGE10");

  print("Articles dans le panier : $panierIds");
  print("Quantités correspondantes : $panierQuantites");
  print("Code promo enregistré : $codesPromo");
  
}

