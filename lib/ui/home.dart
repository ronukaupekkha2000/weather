import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather/models/city.dart';
import 'package:weather/models/constants.dart';

class Home extends StatefulWidget{
  const Home({Key? key}): super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home>{
  Constants myConstants = Constants();

  //initiatilization
  int temperature = 0;
  int maxTemp = 0;
  String weatherStateName = 'Loading..';
  int humidity = 0;
  int windSpeed = 0;

  var currentDate = 'Loading..';
  String imageUrl = '';
  int woeid = 44418; // Default WOEID for London
  String location = 'London'; // Default location

  //get the cities and selected cities data
  var selectedCities = City.getSelectedCities();
  List<String> cities = ['London']; // the list to hold our slected cities. Default is London
  
  List consolidatedWeatherList = []; //to hold the weather data

  //Api calls Url
  String searchLocationUrl = 'https://www.metaweather.com/api/location/search/?query=';
  String searchWeatherUrl = 'https://www.metaweather.com/api/location/';

  //Get the where on earth ID
  void fetchLocation(String location) async {
    var searchResult = await http.get(Uri.parse(searchLocationUrl + location));
    var result = json.decode(searchResult.body)[0];
    
    setState(() {
      woeid = result['woeid'];
    });
  }

  void fetchWeatherData() async {
    var weatherResult = await http.get(Uri.parse(searchWeatherUrl + woeid.toString()));
    var result = json.decode(weatherResult.body);
    var consolidatedWeather = result['consolidated_weather'];
    
    setState(() {
      for(int i = 0; i < 7; i++){
        consolidatedWeather.add(consolidatedWeather[i]);
      }

    temperature = consolidatedWeather[0]['the_temp'].round();
    weatherStateName = consolidatedWeather[0]['weather_state_name'];
    humidity = consolidatedWeather[0]['humidity'].round();
    windSpeed = consolidatedWeather[0]['wind_speed'].round();
    maxTemp = consolidatedWeather[0]['max_temp'].round();

    //data formatting
    var myDate = DateTime.parse(consolidatedWeather[0]['applicable_date']);
    currentDate = DateFormat('EEEE, MMM d').format(myDate);

    //set the image url
    imageUrl = weatherStateName.replaceAll(' ', '').toLowerCase(); //remove spaces and convert to lowercase

    consolidatedWeatherList = consolidatedWeather.toSet().toList(); //Remove duplicates
    });
  }
  

  
  @override
  void initState(){
    fetchLocation(cities[0]);
    fetchWeatherData();
    
    //populate the cities list with selected cities
    for(int i = 0; i < selectedCities.length; i++){
      cities.add(selectedCities[i].city);
    }
    super.initState();
  }

  //create a shader linear gradiant
  final Shader linearGradient = const LinearGradient(
    colors: <Color>[Color(0xffABCFF2), Color(0xff9AC6F3)],
  ).createShader(const Rect.fromLTWH(0.0, 0.0, 200.0, 70.0));
  
  @override
  Widget build(BuildContext context) => throw UnimplementedError();
}