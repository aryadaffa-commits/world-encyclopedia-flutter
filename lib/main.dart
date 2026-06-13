import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {

  TextEditingController cityController =
      TextEditingController();

  String city = "Medan";
  String temperature = "";
  String weather = "";
  String icon = "";

  Future getWeather(String cityName) async {

    String apiKey = "695223d1e0613ef78cf2bb67e504016b";

    String url =
        "https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric";

    var response =
        await http.get(Uri.parse(url));

    var data =
        jsonDecode(response.body);

    setState(() {

      city = data["name"];

      temperature =
          data["main"]["temp"].toString();

      weather =
          data["weather"][0]["main"];

      icon =
          data["weather"][0]["icon"];

    });

  }

  @override
  void initState() {
    super.initState();

    getWeather(city);
  }

  Color getBackgroundColor() {

    if (weather == "Clouds") {
      return Colors.blueGrey;
    }

    else if (weather == "Rain") {
      return Colors.indigo;
    }

    else if (weather == "Clear") {
      return Colors.orange;
    }

    else {
      return Colors.lightBlue;
    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: getBackgroundColor(),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Weather App"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: cityController,

              style: TextStyle(
                color: Colors.white,
              ),

              decoration: InputDecoration(

                filled: true,
                fillColor: Colors.white24,

                hintText: "Masukkan Nama Kota",

                hintStyle: TextStyle(
                  color: Colors.white70,
                ),

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(20),
                ),

                suffixIcon: IconButton(

                  icon: Icon(Icons.search),

                  onPressed: () {

                    getWeather(
                        cityController.text);

                  },
                ),
              ),
            ),

            SizedBox(height: 40),

            Text(
              city,

              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Image.network(
              "https://openweathermap.org/img/wn/$icon@2x.png",
              width: 120,
            ),

            SizedBox(height: 20),

            Text(
              "$temperature °C",

              style: TextStyle(
                fontSize: 45,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 20),

            Text(
              weather,

              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
