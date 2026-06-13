import 'package:flutter/material.dart';

import '../models/country.dart';
import '../services/api_service.dart';
import 'quiz_page.dart';

class DetailPage extends StatelessWidget {
  final Country country;

  const DetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(country.name)),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),

                child: Image.network(country.flag, height: 180),
              ),
            ),

            const SizedBox(height: 30),

            detailCard(Icons.location_city, "Ibu Kota", country.capital),

            detailCard(Icons.language, "Bahasa", country.language),

            detailCard(Icons.attach_money, "Mata Uang", country.currency),

            detailCard(Icons.public, "Wilayah", country.region),

            const SizedBox(height: 20),

            const Text(
              "Kurs terhadap USD",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            FutureBuilder<double>(
              future: ApiService.getRate(country.currency),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.currency_exchange),

                    title: Text("1 USD ≈ ${snapshot.data} ${country.currency}"),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),

            FilledButton.icon(
              onPressed: () async {
                final countries = await ApiService.fetchCountries();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizPage(countries: countries),
                  ),
                );
              },

              icon: const Icon(Icons.quiz),

              label: const Text("Mulai Kuis"),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailCard(IconData icon, String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: Icon(icon),

        title: Text(title),

        subtitle: Text(value),
      ),
    );
  }
}
