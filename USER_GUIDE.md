# TECHNO Shop - Guide d'Utilisation

## 🏠 Navigation du Site

### Menu Principal (Header)
```
[TECHNO Logo]  [Home] [Shop Now] [Orders] [Contact]  [🔍] [🛒 Cart(#)]
```

### 1. Page d'Accueil (Home - `/`)

#### Hero Section
- **Titre Principal**: "EARPHONE BUNDLE"
- **Description**: "iPhone, Earphone, Macbook, Mac & Speaker Available"
- **CTA Bouton**: "Shop Now" → Vers les produits
- **Image**: Placeholder pour les produits featured

#### Sections de Contenu

##### A) Best Seller
- Affiche les 4 premiers produits de la base de données
- Chaque produit a:
  - Image
  - Badge "Sale"
  - Catégorie
  - Nom du produit
  - Prix original (barré) et prix courant
  - Bouton "Add to Cart"

##### B) Shop by Category
- 3 catégories visuelles: Headphone, Earbuds, Macbook
- Images grand format avec étiquettes
- Lien vers les catégories

##### C) Featured Product
- Affiche les 4 premiers produits (réutilisé depuis Best Seller)
- Design similaire sans badge Sale

#### Footer
- Copyright © 2026 TECHNO Shop

---

### 2. Page Produits (Shop Now - `/products`)

**Note**: Contrôlée par `ProductServlet`

- Affiche tous les produits disponibles
- Même design que la section Best Seller
- Fonctionnalité d'ajout au panier immédiate

---

### 3. Page Panier (Cart - `/cart`)

#### Layout: 2 Colonnes

**Colonne Gauche - Articles (2/3 largeur)**
```
┌─────────────────────────────────────┐
│ Your Shopping Cart (Items: X)        │
├─────────────────────────────────────┤
│ Product  │ Price │ Qty │ Sub. │ Act │
├─────────────────────────────────────┤
│ Item 1   │ $199  │  2  │ $398 │ ❌  │
│ Item 2   │ $299  │  1  │ $299 │ ❌  │
├─────────────────────────────────────┤
│ [Clear Cart Button]                 │
└─────────────────────────────────────┘
```

**Colonne Droite - Résumé (1/3 largeur)**
```
┌─────────────────────────┐
│ Order Summary           │
├─────────────────────────┤
│ Subtotal:     $697.00   │
│ Shipping:     FREE      │
│ Tax (0%):     $0.00     │
├─────────────────────────┤
│ Total:        $697.00 🟨│
├─────────────────────────┤
│ CHECKOUT FORM           │
│ [Name Input]            │
│ [Email Input]           │
│ [Place Order Button]    │
└─────────────────────────┘
```

#### Actions Disponibles
- ✏️ Modifier quantité + Update button
- ❌ Supprimer un article
- 🗑️ Vider le panier complet
- 📋 Placer la commande

---

### 4. Page Commandes (Orders - `/orders`)

#### Vide
Quand aucune commande n'est placée:
```
┌─────────────────────────────────────┐
│ Your Orders                         │
│                                     │
│ ❌ No Orders Yet                    │
│ You haven't placed any orders yet   │
│ [Start Shopping Button]             │
└─────────────────────────────────────┘
```

#### Avec Commandes
Pour chaque commande:
```
┌──────────────────────────────────────┐
│ Order #1234  [Completed]  Total: $400│
├──────────────────────────────────────┤
│ Customer: John Doe                   │
│ Items: 2 Product(s)                  │
│ Date: Mar 15, 2026                   │
├──────────────────────────────────────┤
│ Order Items:                         │
│ • Product A × 2 ............ $200    │
│ • Product B × 1 ............ $200    │
├──────────────────────────────────────┤
│ Order Total: $400.00 🟨               │
└──────────────────────────────────────┘
```

---

### 5. Page Succès (Success - `/success`)

Après une commande réussie:

```
┌──────────────────────────────────────┐
│ ✅ Order Confirmed!                  │
│ Thank you for your purchase          │
├──────────────────────────────────────┤
│ Order #1234           Mar 15, 2026   │
├──────────────────────────────────────┤
│ Customer: John Doe                   │
│ Email: john@example.com              │
├──────────────────────────────────────┤
│ Order Items:                         │
│ • Product A × 2 ............ $200    │
│ • Product B × 1 ............ $200    │
├──────────────────────────────────────┤
│ Subtotal:     $400.00                │
│ Shipping:     FREE                   │
│ Tax:          $0.00                  │
│ TOTAL:        $400.00 🟨              │
│                                      │
│ [Continue Shopping] [View Orders]    │
└──────────────────────────────────────┘
```

---

### 6. Page Erreur (Error - `/error`)

```
┌──────────────────────────────────────┐
│ ⚠️ Oops! Something Went Wrong        │
│                                      │
│ The request could not be completed   │
│                                      │
│ [Back to Shop] [View Cart] [Go Home] │
└──────────────────────────────────────┘
```

---

## 🎨 Guide de Style

### Boutons

#### Primaire (Noir)
```
🔘 [Shop Now] - Background noir, texte blanc
```

#### Secondaire (Border Noir)
```
🔘 [Continue Shopping] - Border noir, texte noir
```

#### Accent (Doré/Amber)
```
🟨 $697.00 - Totals en couleur accent
```

#### Danger (Rouge)
```
❌ [Remove] [Clear] - Actions destructrices
```

---

## 🔄 Flux d'Utilisation

### Scénario Classique

1. **Arrivée** → Page d'accueil avec produits en vedette
2. **Exploration** → Cliquer "Shop Now" pour voir tous les produits
3. **Sélection** → Entrer une quantité et cliquer "Add to Cart"
4. **Révision** → Cliquer sur l'icône panier (🛒) pour revoir
5. **Checkout** → Remplir nom + email
6. **Confirmation** → Voir page succès avec détails commande
7. **Historique** → Cliquer "Orders" pour voir toutes les commandes

---

## 📱 Responsive Design

### Desktop (>1024px)
- Grille 4 colonnes de produits
- Layout 2 colonnes sur le panier
- Navigation complète

### Tablette (768px - 1024px)
- Grille 2-3 colonnes de produits
- Layout adapté pour petit écran

### Mobile (<768px)
- Grille 1 colonne de produits
- Panier sur 1 seule colonne
- Navigation mobile-friendly

---

## 🎯 Raccourcis Clés

| Page | URL | Description |
|------|-----|-------------|
| Accueil | `/` | Page d'accueil avec featured products |
| Produits | `/products` | Catalogue complet |
| Panier | `/cart` | Panier et checkout |
| Commandes | `/orders` | Historique des commandes |
| Succès | `/success` | Confirmation après achat |
| Erreur | `/error` | Messages d'erreur |

---

## 💡 Conseils d'Utilisation

1. **Ajouter au Panier**: Sélectionnez une quantité, puis cliquez le bouton
2. **Modifier le Panier**: Changez la quantité dans le tableau et cliquez Update
3. **Voir le Total**: Le total de la commande est affichée en doré/amber
4. **Historique**: Vos commandes sont sauvegardées dans la base de données

---

**Last Updated**: 2026  
**Design Version**: 1.0  
**Brand**: TECHNO
