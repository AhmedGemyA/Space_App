import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:space/core/gen/assets.gen.dart';
import 'package:space/core/theme/colorBalet.dart';
import 'package:space/core/theme/themeManager.dart';
import 'package:space/explorarPageView/explorarPageView.dart';

class Splashview extends StatefulWidget {
  static const routName='/';
  const Splashview({super.key});

  @override
  State<Splashview> createState() => _SplashviewState();
}

class _SplashviewState extends State<Splashview> {



  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child:Scaffold(
          backgroundColor: Color(0xFF0E0E0E),
          body: Container(

            decoration: BoxDecoration(
              image: DecorationImage(image: Assets.images.spaceBackgrauendSplashScreen.provider())
            ) ,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(),
                  Text("Explore\n The\n Universe ",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 48,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Bounceable(
                    onTap: (){
                      Navigator.pushReplacementNamed(context, Explorarpageview.routeName);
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
                            Text("Explore", style: ThemeManager.theme.textTheme.titleLarge ,),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ) ,
          ),
        )
    );
  }
}
