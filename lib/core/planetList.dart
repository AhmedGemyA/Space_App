import 'package:space/core/gen/assets.gen.dart';

 class Planetlist {
  final String name;
  final AssetGenImage image;
  final String model3d;
  Planetlist({required this.name,required this.image,required this.model3d});

  static final List<Planetlist> planets =[
    Planetlist(name: "Sun", image: Assets.images.sun,model3d: Assets.models.sun),
    Planetlist(name: "Mercury", image: Assets.images.mercury,model3d: Assets.models.mercury),
    Planetlist(name: "Venus", image: Assets.images.venus,model3d: Assets.models.venus),
    Planetlist(name: "Earth", image: Assets.images.earth,model3d: Assets.models.earth),
    Planetlist(name: "Mars", image: Assets.images.mars,model3d: Assets.models.mars),
    Planetlist(name: "Jupiter", image: Assets.images.jupiter,model3d: Assets.models.jupiter),
    Planetlist(name: "Saturn", image: Assets.images.saturn,model3d: Assets.models.saturn),
    Planetlist(name: "Uranus", image: Assets.images.uranus,model3d: Assets.models.uranus),
    Planetlist(name: "Neptune", image: Assets.images.neptune,model3d: Assets.models.neptune),
  ];
}