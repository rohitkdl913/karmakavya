class SearchResult {
  final String id;
  final String title;
  final String category;
  final String? subtitle;

  const SearchResult({
    required this.id,
    required this.title,
    required this.category,
    this.subtitle,
  });
}

class SearchCategory {
  final String title;
  final String icon;

  const SearchCategory({required this.title, required this.icon});
}

class SearchRepository {
  static const recentSearches = [
    'Gayatri mantra',
    'Vishnu sahasranam',
    'Aarti',
  ];

  static const searchResults = [
    SearchResult(
      id: '1',
      title: 'Shreemad Bhagwad Geeta',
      category: 'Scriptures',
    ),
    SearchResult(id: '2', title: 'Gayatri Mantra', category: 'Mantras'),
    SearchResult(id: '3', title: 'Vishnu Sahasranam', category: 'Stotrams'),
    SearchResult(id: '4', title: 'Hanuman Chalisa', category: 'Mantras'),
    SearchResult(id: '5', title: 'Rig Veda', category: 'Vedas'),
  ];

  static const categories = [
    SearchCategory(title: 'Karmakanda', icon: 'auto_graph'),
    SearchCategory(title: 'Purana', icon: 'menu_book'),
    SearchCategory(title: 'Stotram', icon: 'music_note'),
    SearchCategory(title: 'Namawali', icon: 'spa'),
    SearchCategory(title: 'Aarati', icon: 'lightbulb'),
    SearchCategory(title: 'Graha Jap', icon: 'star'),
    SearchCategory(title: 'Veda', icon: 'book'),
    SearchCategory(title: 'Antyakarma', icon: 'local_florist'),
  ];
}
