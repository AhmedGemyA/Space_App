import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:space/planetDitalesView/planetModel.dart';

Future<List<PlanetModel>>loadPlanets() async{
  final String jsonString = await rootBundle.loadString('assets/data/planetsData.json');
  final List data = json.decode(jsonString);
  return data .map((e)=>PlanetModel.fromjson(e)).toList();
}