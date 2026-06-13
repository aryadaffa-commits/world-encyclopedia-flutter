import 'package:flutter/material.dart';
import '../models/country.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Country>> countries;

  String search = '';

  @override
  void initState() {
    super.initState();

    countries = ApiService.fetchCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("World Encyclopedia"),

        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Card(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Cari Negara",

                  prefixIcon: Icon(Icons.search),

                  border: InputBorder.none,
                ),

                onChanged: (value) {
                  setState(() {
                    search = value.toLowerCase();
                  });
                },
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: FutureBuilder<List<Country>>(
                future: countries,

                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }

                  final filtered = snapshot.data!
                      .where(
                        (country) =>
                            country.name.toLowerCase().contains(search),
                      )
                      .toList();

                  return ListView.builder(
                    itemCount: filtered.length,

                    itemBuilder: (context, index) {
                      final country = filtered[index];

                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: Image.network(country.flag, width: 50),

                          title: Text(country.name),

                          subtitle: Text("Capital: ${country.capital}"),

                          trailing: const Icon(Icons.arrow_forward_ios),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailPage(country: country),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
