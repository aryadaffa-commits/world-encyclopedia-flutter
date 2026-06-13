class Country {
  final String name;
  final String capital;
  final String flag;
  final String language;
  final String currency;
  final String region;

  Country({
    required this.name,
    required this.capital,
    required this.flag,
    required this.language,
    required this.currency,
    required this.region,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name']['common'] ?? '-',

      capital: json['capital'] != null ? json['capital'][0] : '-',

      flag: json['flags']['png'] ?? '',

      language: json['languages'] != null
          ? json['languages'].values.first.toString()
          : '-',

      currency: json['currencies'] != null
          ? json['currencies'].keys.first
          : '-',

      region: json['region'] ?? '-',
    );
  }
}
