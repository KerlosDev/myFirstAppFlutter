import 'package:flutter/material.dart';

class Item {
  final String name;
  final Color color;
  final String description;

  Item({required this.name, required this.description, required this.color});
}

List<Item> items = [
  Item(name: "Football", description: "This is a Football", color: Colors.blue),
  Item(
    name: "Basketball",
    description: "This is a Basketball",
    color: Colors.red,
  ),
  Item(name: "Tennis", description: "This is a Tennis", color: Colors.green),
  Item(
    name: "Volleyball",
    description: "This is a Volleyball",
    color: Colors.orange,
  ),
];
