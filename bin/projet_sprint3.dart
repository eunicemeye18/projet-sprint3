void main() {



  // Mercredi : Le catalogue évolue en liste de fiches objets (Maps explicites)
  List<Map<String, Object>> catalogue = [
    {"id": "ART-01", "nom": "Chaussures", "prix": 45000},
    {"id": "ART-02", "nom": "Sac", "prix": 25000}
  ];

  // NOUVEAUTÉ : Le panier fusionne ses listes dans une Map Clé (ID) -> Valeur (Quantité)
  Map<String, int> panier = {"ART-01": 2, "ART-02": 1};
  Set<String> codesPromo = {"FORGE10"};

  double totalBrut = 0;

  // On extrait les clés de la Map sous forme de liste pour le parcours indexé
  List<String> clesPanier = panier.keys.toList();

  // Boucle 1 : Parcours de la Map Panier via ses clés
  for (int i = 0; i < clesPanier.length; i++) {
    String idArticle = clesPanier[i];
    int quantite = panier[idArticle]!; // Le '!' certifie que la valeur n'est pas nulle

    // Boucle 2 : Recherche de la correspondance de prix dans le catalogue
    for (int j = 0; j < catalogue.length; j++) {
      Map<String, Object> article = catalogue[j];
      String idCatalogue = article["id"] as String; // Cast explicite obligatoire

      if (idCatalogue == idArticle) {
        int prixUnitaire = article["prix"] as int; // Cast explicite obligatoire
        totalBrut = totalBrut + (prixUnitaire * quantite);
      }
    }
  }

  print("Sous-total brut calculé par Map : $totalBrut FCFA");
  
  // Reste du traitement de la remise (FORGE10) identique...

  // // Nous créons 4 listes simples indépendantes et strictement typées
  // List<String> catalogueIds = ["ART-01", "ART-02", "ART-03"];
  // List<String> catalogueNoms = ["Chaussures", "Sac", "Gourde"];
  // List<int> cataloguePrix = [45000, 25000, 12000];
  // List<bool> catalogueStock = [true, true, false];

  // print("--- ARTICLES EN STOCK ---");

  // // La boucle for classique compte de 0 à 2 (taille des listes)
  // for (int i = 0; i < catalogueNoms.length; i++) {
    
  //   // On vérifie le stock à la case numéro 'i'
  //   if (catalogueStock[i] == true) {
      
  //     // On récupère le nom et le prix correspondants à la même case 'i'
  //     String nom = catalogueNoms[i];
  //     int prix = cataloguePrix[i];
      
  //     print("Produit : $nom - Prix : $prix FCFA");
  //   }
  // }
  
  // // Une liste pour stocker les IDs commandés, une autre pour stocker les Quantités.
  // List<String> panierIds = [];
  // List<int> panierQuantites = [];

  // // Un Set reste un ensemble simple de textes uniques (sans doublons)
  // Set<String> codesPromo = {};

  // // Ajouter des articles : on ajoute l'ID et la quantité aux mêmes positions
  // panierIds.add("ART-01");
  // panierQuantites.add(2); // Signifie : 2 fois l'article ART-01

  // panierIds.add("ART-02");
  // panierQuantites.add(1); // Signifie : 1 fois l'article ART-02

  // // Ajout du code promo (le Set élimine les copies)
  // codesPromo.add("FORGE10");
  // codesPromo.add("FORGE10");

  // print("Articles dans le panier : $panierIds");
  // print("Quantités correspondantes : $panierQuantites");
  // print("Code promo enregistré : $codesPromo");
  
}

