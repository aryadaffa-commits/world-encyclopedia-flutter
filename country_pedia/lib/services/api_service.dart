import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/country.dart';

class ApiService {

  static Future<List<Country>> fetchCountries() async {

    final response = await http.get(
      Uri.parse('https://restcountries.com/v3.1/all'),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((json) => Country.fromJson(json))
          .toList();

    } else {

      throw Exception('Gagal mengambil data');
    }
  }

  // ← getRate HARUS di sini
  static Future<double> getRate(
      String currencyCode) async {

    final response = await http.get(
      Uri.parse(
        'https://open.er-api.com/v6/latest/USD',
      ),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return data['rates'][currencyCode]
              ?.toDouble() ??
          0.0;
    }

    return 0.0;
  }
}