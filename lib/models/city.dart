class City {
  final String name;
  final String category;

  City({required this.name, required this.category});

  factory City.fromJson(String category, List<String> cities) {
    return City(name: category, category: "Civilization"); 
    // Este modelo se expandirá según la lógica de juego deducida
  }
}
