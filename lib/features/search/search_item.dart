class SearchItem {
  const SearchItem({required this.title, required this.description});

  final String title;
  final String description;
}

// Données fictives, à remplacer par les vraies données d'Argus.
const sampleItems = [
  SearchItem(title: 'Paris', description: 'Ville de France'),
  SearchItem(title: 'Lyon', description: 'Ville de France'),
  SearchItem(title: 'Bruxelles', description: 'Ville de Belgique'),
  SearchItem(title: 'Madrid', description: "Ville d'Espagne"),
  SearchItem(title: 'Rome', description: "Ville d'Italie"),
];
