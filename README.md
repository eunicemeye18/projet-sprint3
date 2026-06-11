# Sprint 03 - Moteur de Panier d'Achat Console en Dart

## Présentation

Ce projet a été réalisé dans le cadre du **Sprint 03 : Structures de Contrôle & Collections Dart**.

L'objectif était de concevoir un moteur de panier d'achat fonctionnant en console tout en appliquant les notions fondamentales de :

* Structures conditionnelles (`if`, `else`)
* Boucles (`for`, `while`)
* Collections Dart :

  * `List`
  * `Set`
  * `Map`
* Gestion des stocks
* Calcul dynamique du panier
* Interaction utilisateur avec `dart:io`

Le projet a été développé progressivement durant la semaine selon la méthode FORGE.

---

# Objectifs pédagogiques du Sprint

Ce sprint avait pour but d'apprendre à :

* Stocker des données en mémoire
* Parcourir des collections
* Éviter les doublons grâce aux `Set`
* Associer des clés à des valeurs avec les `Map`
* Construire un algorithme de panier d'achat
* Créer une interface console interactive

---

# Architecture finale du projet

## Catalogue

Le catalogue est stocké sous forme de :

```dart
List<Map<String, Object>>
```

Chaque article possède :

```dart
{
  "id": "1",
  "nom": "Chaussures",
  "prix": 45000,
  "enStock": true
}
```

### Pourquoi ce choix ?

* Une `List` conserve l'ordre des articles.
* Une `Map` représente un objet complexe.
* Les clés permettent d'accéder facilement aux informations.

---

## Panier

Le panier est stocké sous forme de :

```dart
Map<String, int>
```

Exemple :

```dart
{
  "1": 2,
  "2": 1
}
```

Signification :

* Produit ID 1 → quantité 2
* Produit ID 2 → quantité 1

### Pourquoi utiliser une Map ?

Au lieu d'avoir plusieurs listes séparées, une seule structure permet :

* d'associer directement l'ID à sa quantité
* d'incrémenter facilement les quantités
* d'éviter les recherches inutiles

Exemple :

```dart
panier[id] = panier[id]! + 1;
```

---

# Déroulement du Sprint

---

# Lundi : Découverte des Listes

## Objectif

Comprendre la structure `List`.

### Implémentation

Création de plusieurs listes :

```dart
List<String> catalogueIds
List<String> catalogueNoms
List<int> cataloguePrix
List<bool> catalogueStock
```

### Notions travaillées

* indexation
* parcours avec `for`
* conditions `if`
* filtrage des produits disponibles

### Exemple

```dart
if (catalogueStock[i] == true)
```

Cette condition permet d'afficher uniquement les produits en stock.

### Compétences acquises

* Manipulation des listes
* Utilisation des indices
* Filtrage conditionnel

---

# Mardi : Introduction aux Set et Map

## Objectif

Découvrir les structures adaptées à des besoins spécifiques.

### Utilisation du Set

```dart
Set<String> codesPromo = {};
```

Le Set garantit l'unicité.

Exemple :

```dart
codesPromo.add("FORGE10");
codesPromo.add("FORGE10");
```

Résultat :

```dart
{FORGE10}
```

Le doublon est automatiquement ignoré.

### Utilisation des Map

Le catalogue devient :

```dart
Map<String, Object>
```

Exemple :

```dart
{
  "id": "ART-01",
  "nom": "Chaussures",
  "prix": 45000
}
```

### Compétences acquises

* Gestion des doublons avec Set
* Représentation d'objets avec Map
* Typage explicite des collections

---

# Mercredi : Calcul du panier

## Objectif

Construire les algorithmes métiers.

### Parcours du panier

```dart
for (...)
```

### Recherche du produit dans le catalogue

```dart
if (idCatalogue == idArticle)
```

### Calcul du sous-total

```dart
totalBrut = totalBrut + (prixUnitaire * quantite);
```

### Compétences acquises

* Parcours imbriqué
* Recherche d'informations
* Calcul dynamique
* Agrégation de données

---

# Jeudi : Menu interactif

## Objectif

Transformer l'algorithme en véritable application console.

### Bibliothèque utilisée

```dart
import 'dart:io';
```

### Boucle principale

```dart
while (true)
```

Le programme reste actif jusqu'à ce que l'utilisateur choisisse de quitter.

### Menu disponible

```text
1. Afficher le catalogue
2. Ajouter un produit
3. Voir le panier
4. Fermer la caisse
```

### Lecture utilisateur

```dart
stdin.readLineSync();
```

### Gestion du stock

Avant l'ajout :

```dart
if (art["enStock"] as bool)
```

Le produit n'est ajouté que s'il est disponible.

### Gestion des quantités

Si le produit existe déjà :

```dart
panier[id] = panier[id]! + 1;
```

Sinon :

```dart
panier[id] = 1;
```

### Compétences acquises

* Boucle infinie contrôlée
* Interaction utilisateur
* Mise à jour dynamique des données
* Gestion d'état d'une application console

---

# Fonctionnement détaillé

## Afficher le catalogue

Parcourt toute la liste :

```dart
for (int i = 0; i < catalogue.length; i++)
```

Affiche :

* ID
* Nom
* Prix
* Disponibilité

---

## Ajouter un article

L'utilisateur saisit un ID.

Le programme :

1. Parcourt le catalogue.
2. Vérifie l'existence de l'article.
3. Vérifie le stock.
4. Ajoute ou incrémente la quantité.

---

## Voir le panier

Le programme :

1. Récupère les clés de la Map panier.
2. Recherche chaque produit dans le catalogue.
3. Calcule les sous-totaux.
4. Calcule le total général.

Exemple :

```text
Chaussures x2 = 90000 FCFA
Sac x1 = 25000 FCFA

TOTAL : 115000 FCFA
```

---

# Concepts Dart utilisés

## List

```dart
List<Map<String, Object>>
```

Stockage ordonné du catalogue.

---

## Map

```dart
Map<String, int>
```

Association ID → Quantité.

---

## Set

```dart
Set<String>
```

Prévu pour la gestion des codes promotionnels sans doublons.

---

## Conditions

```dart
if
else
```

Utilisées pour :

* vérifier le stock
* vérifier l'existence d'un article
* contrôler les actions utilisateur

---

## Boucles

### for

```dart
for (...)
```

Parcours des collections.

### while

```dart
while(true)
```

Maintien du menu interactif.

---

# Améliorations possibles

Pour respecter totalement le cahier des charges du Sprint :

## Ajouter la suppression d'un article

Option :

```text
5. Supprimer un article
```

---

## Ajouter le vidage du panier

Option :

```text
6. Vider le panier
```

---

## Ajouter les codes promotionnels

Utiliser :

```dart
Set<String> codesPromo
```

Puis appliquer :

```dart
10% de remise
```

sur le total.

---

## Ajouter les taxes

Calcul :

```dart
totalTTC = totalHT + taxe
```

---

## Sécuriser davantage les saisies

Exemples :

* ID vide
* choix invalide
* caractères spéciaux

---

# Bilan du Sprint

Ce projet m'a permis de comprendre concrètement :

* la différence entre List, Set et Map ;
* l'intérêt des collections adaptées au problème ;
* le parcours de données avec les boucles ;
* la gestion des conditions métier ;
* la création d'une application console interactive en Dart.

L'évolution du projet tout au long de la semaine montre comment un simple stockage de données peut progressivement devenir un moteur de panier d'achat complet et maintenable.

