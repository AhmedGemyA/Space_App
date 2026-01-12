import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:space/core/gen/assets.gen.dart';
import 'package:space/core/theme/colorBalet.dart';
import 'package:space/core/theme/themeManager.dart';
import 'package:space/core/planetList.dart';
import 'package:space/planetDitalesView/planetDataServes.dart';
import 'package:space/planetDitalesView/planetDitalesView.dart';
import 'package:space/planetDitalesView/planetModel.dart';

class Explorarpageview extends StatefulWidget {
  static const routeName= 'explorar';
  const Explorarpageview({super.key});

  @override
  State<Explorarpageview> createState() => _ExplorarpageviewState();
}

class _ExplorarpageviewState extends State<Explorarpageview> {

  int curantIndex =3;
  List <PlanetModel> planets =[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadPlanets().then((data){
      setState(() {
        planets = data ;
      });
    });
  }



  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colorbalet.appBackgroundColor,
          body: Column(
            children: [
              Container(
                width: double.infinity,
                child: Stack(
                  children: [
                    Image(image: Assets.images.backgraundimageforExplorarpage.provider(),
                    fit: BoxFit.cover,
                    ),
                    Image(image: Assets.images.gradiant.provider(),
                    fit: BoxFit.cover,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 26),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("Explore",
                              style: ThemeManager.theme.textTheme.headlineSmall ,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 98,),
                              child: Text("Which planet \n would you like to explore?",
                                style: ThemeManager.theme.textTheme.headlineSmall,
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Center(
                        child: Planetlist.planets[curantIndex].image.image(
                          fit: BoxFit.contain,
                          width: 342,
                          height: 339
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 38),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Bounceable(
                              onTap: (){
                                setState(() {
                                  curantIndex = (curantIndex - 1 + Planetlist.planets.length) % Planetlist.planets.length;
                                });
                              },
                              child: Container(
                                width: 43,
                                height: 43,
                                decoration: BoxDecoration(
                                    color: Colorbalet.primareColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                child: Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Text(
                              Planetlist.planets[curantIndex].name,
                              style: ThemeManager.theme.textTheme.headlineSmall ,
                            ),
                            Bounceable(
                              onTap: (){
                                setState(() {
                                  curantIndex = (curantIndex + 1) % Planetlist.planets.length;
                                });
                              },
                              child: Container(
                                width: 43,
                                height: 43,
                                decoration: BoxDecoration(
                                    color: Colorbalet.primareColor,
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                child: Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Bounceable(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Planetditalesview(planet: Planetlist.planets[curantIndex], planets: planets[curantIndex],)));
                          },
                          child: Container(
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colorbalet.primareColor,
                              borderRadius: BorderRadius.circular(29),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 26),
                              child: Row(
                                children: [
                                  Text("Explore ${Planetlist.planets[curantIndex].name}", style: ThemeManager.theme.textTheme.titleLarge ,),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
    );
  }
}

