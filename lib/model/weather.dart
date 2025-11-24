class Weather {
  final String cityName;
  final double tempaerature;
  final String mainCondition;

  Weather({
    required this.cityName,
    required this.tempaerature,
    required this.mainCondition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'], 
      tempaerature: (json['main']['temp'].toDouble() / 10), 
      mainCondition: json['weather'][0]['main']
    );
  }

}
