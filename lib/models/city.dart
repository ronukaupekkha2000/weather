class City {
  bool isSelected;
  final String city;
  final String country;
  final bool isDefault;

  City({required this.isSelected, required this.city, required this.country, required this.isDefault});

  //List of Cities data
  static List<City> citiesList = [
    City(isSelected: false, city: "New York", country: "USA", isDefault: true),
    City(isSelected: false, city: "London", country: "UK", isDefault: false),
    City(isSelected: false, city: "Tokyo", country: "Japan", isDefault: false),
    City(isSelected: false, city: "Sydney", country: "Australia", isDefault: false),
    City(isSelected: false, city: "Paris", country: "France", isDefault: false),
    City(isSelected: false, city: "Berlin", country: "Germany", isDefault: false),
    City(isSelected: false, city: "Moscow", country: "Russia", isDefault: false),
    City(isSelected: false, city: "Beijing", country: "China", isDefault: false),
    City(isSelected: false, city: "Rio de Janeiro", country: "Brazil", isDefault: false),
    City(isSelected: false, city: "Cape Town", country: "South Africa", isDefault: false),
  ];

  //Get the selected cities
  static List<City> getSelectedCities() {
    List<City> selectedCities = City.citiesList;
    return selectedCities
        .where((city) => city.isSelected == true)
        .toList();
  }
}

