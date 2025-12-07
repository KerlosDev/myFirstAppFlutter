import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/modules/qustion_module.dart';
import 'package:flutter_application_1/widgets/button.dart';
import 'package:flutter_application_1/widgets/qustion.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int selectedIndex = 0;
  int score = 0;
  bool showScore = true;
  String userName = '';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.yellow,
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromARGB(255, 24, 42, 68),
                      offset: Offset(0, 6),
                    ),
                  ],
                  border: Border.all(color: Colors.black, width: 2),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  '$userName',
                  style: TextStyle(
                    fontSize: 50,
                    fontFamily: 'Quinia',
                    color: Colors.black,
                  ),
                ),
              ),
              if (selectedIndex < qustions.length)
                QustionBox(
                  text: qustions[selectedIndex].title,
                  onPressed: () {},
                  color: qustions[selectedIndex].color,
                )
              else
                const Text(
                  'No more questions!',
                  style: TextStyle(
                    fontSize: 30,
                    fontFamily: 'Quinia',
                    color: Colors.black,
                  ),
                ),
              if (selectedIndex < qustions.length)
                ...qustions[selectedIndex].answers.asMap().entries.map((entry) {
                  int index = entry.key;
                  String item = entry.value;
                  return Column(
                    children: [
                      Button(
                        text: item,
                        onPressed: () {
                          HapticFeedback.vibrate();
                          if (index ==
                              qustions[selectedIndex].correctAnswerIndex) {
                            score += 1;
                          }
                          debugPrint(
                            ' answer choosed : $item,index of answer:$index}',
                          );
                          setState(() {
                            selectedIndex += 1;
                          });
                          debugPrint('${item} pressed');
                        },
                        color:
                            index == 0
                                ? Colors.red
                                : index == 1
                                ? Colors.green
                                : index == 2
                                ? Colors.blue
                                : Colors.teal,
                      ),
                    ],
                  );
                }).toList()
              else
                Column(
                  children: [
                    const Text(
                      'No more items!',
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: 'Quinia',
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      ' score: $score ',
                      style: const TextStyle(
                        fontSize: 20,
                        fontFamily: 'Quinia',
                        color: Colors.black,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          selectedIndex = 0;
                          score = 0;
                        });
                      },
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              qustions.length > selectedIndex
                  ? Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Show Score',
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Quinia',
                                color: Colors.black,
                              ),
                            ),
                            Switch(
                              activeColor: const Color.fromARGB(255, 255, 1, 1),
                              activeTrackColor: const Color.fromARGB(
                                255,
                                255,
                                182,
                                182,
                              ),
                              value: showScore,
                              onChanged: (value) {
                                setState(() {
                                  showScore = value;
                                });
                              },
                            ),
                          ],
                        ),
                        if (showScore)
                          Text(
                            ' score: $score ',
                            style: const TextStyle(
                              fontSize: 20,
                              fontFamily: 'Quinia',
                              color: Colors.black,
                            ),
                          ),
                        TextField(
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Enter your name',
                          ),
                          onSubmitted:
                              (value) => {
                                debugPrint('Name entered: $value'),
                                setState(() {
                                  userName = value;
                                }),
                              },
                        ),
                      ],
                    ),
                  )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
