import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CountryPedia',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const CountryPage(),
    );
  }
}

class CountryPage extends StatefulWidget {
  const CountryPage({super.key});

  @override
  State<CountryPage> createState() => _CountryPageState();
}

class _CountryPageState extends State<CountryPage> {
  final TextEditingController controller =
      TextEditingController();

  String name = "";
  String capital = "";
  String region = "";
  String population = "";
  String area = "";
  String language = "";
  String currency = "";
  String currencyCode = "";
  String flag = "";
  String usdRate = "";

  bool loading = false;

  Future<void> searchCountry() async {
    if (controller.text.isEmpty) return;

    setState(() {
      loading = true;
    });

    try {
      final countryResponse = await http.get(
        Uri.parse(
          "https://restcountries.com/v3.1/name/${controller.text}",
        ),
      );

      final countryData =
          jsonDecode(countryResponse.body);

      final country = countryData[0];

      String code =
          country["currencies"].keys.first;

      final rateResponse = await http.get(
        Uri.parse(
          "https://open.er-api.com/v6/latest/USD",
        ),
      );

      final rateData =
          jsonDecode(rateResponse.body);

      setState(() {
        name = country["name"]["common"];
        capital = country["capital"][0];
        region = country["region"];
        population =
            country["population"].toString();
        area = country["area"].toString();

        language =
            country["languages"].values.first;

        currency =
            country["currencies"]
                .values
                .first["name"];

        currencyCode = code;

        flag = country["flags"]["png"];

        usdRate =
            rateData["rates"][code]
                .toString();
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Negara tidak ditemukan",
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    controller.text = "Indonesia";
    searchCountry();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.indigo,
              Colors.blue,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(16),
            child: Column(
              children: [

                const SizedBox(height: 10),

                const Text(
                  "🌍 CountryPedia",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: controller,
                  decoration:
                      InputDecoration(
                    filled: true,
                    fillColor:
                        Colors.white,
                    hintText:
                        "Cari negara...",
                    suffixIcon:
                        IconButton(
                      icon:
                          const Icon(
                        Icons.search,
                      ),
                      onPressed:
                          searchCountry,
                    ),
                    border:
                        OutlineInputBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  15),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                if (loading)
                  const CircularProgressIndicator(),

                if (!loading)
                  Expanded(
                    child: SingleChildScrollView(
                      child: Card(
                        elevation: 10,
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                                      20),
                        ),
                        child: Padding(
                          padding:
                              const EdgeInsets
                                  .all(20),
                          child: Column(
                            children: [

                              if (flag
                                  .isNotEmpty)
                                ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(
                                          10),
                                  child:
                                      Image.network(
                                    flag,
                                    height:
                                        120,
                                  ),
                                ),

                              const SizedBox(
                                  height:
                                      20),

                              Text(
                                name,
                                style:
                                    const TextStyle(
                                  fontSize:
                                      28,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const Divider(),

                              infoTile(
                                  "🏛 Ibukota",
                                  capital),

                              infoTile(
                                  "🌎 Benua",
                                  region),

                              infoTile(
                                  "👥 Populasi",
                                  population),

                              infoTile(
                                  "📏 Luas Wilayah",
                                  "$area km²"),

                              infoTile(
                                  "🗣 Bahasa",
                                  language),

                              infoTile(
                                  "💰 Mata Uang",
                                  currency),

                              infoTile(
                                  "🔤 Kode",
                                  currencyCode),

                              infoTile(
                                "💵 Nilai Tukar",
                                "1 USD = $usdRate $currencyCode",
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
        ),
      ),
    );
  }

  Widget infoTile(
      String title,
      String value) {
    return ListTile(
      leading: const Icon(
        Icons.arrow_right,
      ),
      title: Text(title),
      subtitle: Text(value),
    );
  }
}