import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:space/core/gen/assets.gen.dart';
import 'package:space/core/planetList.dart';
import 'package:space/core/theme/colorBalet.dart';
import 'package:space/core/theme/themeManager.dart';
import 'package:space/planetDitalesView/planetModel.dart';

class Planetditalesview extends StatelessWidget {
  final String routName = '/PlanetDitalesView';
  final Planetlist planet;
  final PlanetModel planets;
  const Planetditalesview({
    super.key,
    required this.planet,
    required this.planets,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colorbalet.appBackgroundColor,
        body:SizedBox.expand(
          child: Stack(
            children: [
              Image(image: Assets.images.backgraundimageforExplorarpage.provider(),
                fit: BoxFit.cover,
              ),
              Image(image: Assets.images.gradiant.provider(),
                fit: BoxFit.cover,
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16,top: 22,bottom: 36),
                    child: Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        color: Colorbalet.primareColor,
                        shape: BoxShape.circle
                      ),
                      child:IconButton(onPressed: (){
                        Navigator.pop(context);
                      }, icon: Icon(Icons.arrow_back),
                      color: Colors.white,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      planets.name,
                      style: ThemeManager.theme.textTheme.headlineSmall,textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16,right: 16,top: 101),
                child: Column(
                  spacing: 5,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 39,bottom: 16),
                        child: Text(
                          planets.title,
                          textAlign: TextAlign.left,
                          style: ThemeManager.theme.textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ModelViewer(
                        src: planet.model3d,
                        autoRotate: true,
                        cameraControls: true,
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 36),
                        child: Container(
                          child: SingleChildScrollView(
                            child: Column(
                              spacing: 15,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "About",
                                  style: ThemeManager.theme.textTheme.headlineSmall!
                                      .copyWith(),
                                ),
                                Text(
                                  planets.about,
                                  style: ThemeManager.theme.textTheme.titleMedium!
                                      .copyWith(fontWeight: FontWeight.w300),
                                ),

                                Text(
                                  "Distance from Sun (km)${planets.distance}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Length of Day (hours)${planets.lengthOfDay}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Orbital Period (Earth years)${planets.orbitalPeriod}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Radius (km)${planets.radius}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Mass (kg)${planets.mass}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Gravity (m/s²)${planets.gravity}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                                Text(
                                  "Surface Area (km²)${planets.surfaceArea}",
                                  style: ThemeManager.theme.textTheme.titleMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ),
    );
  }
}
