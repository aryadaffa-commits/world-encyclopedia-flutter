import 'dart:math';

import 'package:flutter/material.dart';

import '../models/country.dart';

class QuizPage extends StatefulWidget {
  final List<Country> countries;

  const QuizPage({
    super.key,
    required this.countries,
  });

  @override
  State<QuizPage> createState() =>
      _QuizPageState();
}

class _QuizPageState
    extends State<QuizPage> {

  late Country answer;

  List<Country> options = [];

  int score = 0;

  String result = '';

  @override
  void initState() {
    super.initState();

    generateQuestion();
  }

  void generateQuestion() {

    final random = Random();

    answer = widget.countries[
      random.nextInt(
        widget.countries.length,
      )
    ];

    options = [answer];

    while (options.length < 4) {

      final country =
          widget.countries[
        random.nextInt(
          widget.countries.length,
        )
      ];

      if (!options.contains(country)) {

        options.add(country);
      }
    }

    options.shuffle();
  }

  void checkAnswer(
      Country selected) {

    setState(() {

      if (selected.name ==
          answer.name) {

        score += 10;

        result = "Benar!";
      } else {

        result =
            "Salah! Jawaban: ${answer.name}";
      }

      generateQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
            const Text("World Quiz"),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            Text(
              "Skor: $score",

              style:
                  const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Expanded(

              child: Column(

                children: [

                  ClipRRect(

                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),

                    child:
                        Image.network(

                      answer.flag,

                      height: 180,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(
                    "Negara apakah ini?",

                    style:
                        TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  ...options.map(

                    (country) {

                      return Padding(

                        padding:
                            const EdgeInsets.only(
                          bottom: 10,
                        ),

                        child:
                            FilledButton(

                          onPressed:
                              () {

                            checkAnswer(
                              country,
                            );
                          },

                          child: Text(
                            country.name,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(

                    result,

                    style:
                        const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}