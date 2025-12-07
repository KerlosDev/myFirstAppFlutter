import 'package:flutter/material.dart';

class Qustion {
  final String title;
  final List<String> answers;
  final int correctAnswerIndex;
  final Color color;

  const Qustion({
    required this.title,
    required this.answers,
    required this.correctAnswerIndex,
    required this.color,
  });
}

List<Qustion> qustions = [
  Qustion(
    title: "What is the capital of France?",
    answers: ["Paris", "London", "Berlin", "Madrid"],
    correctAnswerIndex: 0,
    color: Colors.yellow,
  ),
  Qustion(
    title: "What is the capital of Germany?",
    answers: ["Munich", "Hamburg", "Berlin", "Frankfurt"],
    correctAnswerIndex: 2,
    color: Colors.yellow,
  ),
  Qustion(
    title: "What is the capital of Italy?",
    answers: ["Venice", "Milan", "Rome", "Florence"],
    correctAnswerIndex: 2,
    color: Colors.yellow,
  ),
  Qustion(
    title: "What is the capital of Spain?",
    answers: ["Barcelona", "Madrid", "Seville", "Valencia"],
    correctAnswerIndex: 1,
    color: Colors.yellow,
  ),
];
