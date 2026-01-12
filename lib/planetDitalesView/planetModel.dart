class PlanetModel {
  final String name;
  final String image;
  final String model3d;
  final String title;
  final String about;
  final String distance;
  final String lengthOfDay;
  final String orbitalPeriod;
  final String radius;
  final String mass;
  final String gravity;
  final String surfaceArea;

  PlanetModel({
    required this.name,
    required this.image,
    required this.model3d,
    required this.title,
    required this.about,
    required this.distance,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });

  factory PlanetModel.fromjson(Map<String,dynamic>json){
    return PlanetModel(name: json['Planet Name'], image: json['PNG Image'], model3d: json['3D Model'], title: json['Title'], about: json['About'], distance: json['Distance from Sun (km)'], lengthOfDay: json['Length of Day (hours)'], orbitalPeriod: json['Orbital Period (Earth years)'], radius: json['Radius (km)'], mass: json['Mass (kg)'], gravity: json['Gravity (m/s²)'], surfaceArea: json['Surface Area (km²)']);
  }

}