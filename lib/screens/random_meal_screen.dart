import 'package:flutter/material.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  var meal;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future load() async {
    meal = await MealApi.fetchRandomMeal();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) return Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      appBar: AppBar(title: Text("Random Recipe")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(meal.thumb),
            SizedBox(height: 16),
            Text(meal.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(meal.instructions),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MealDetailScreen(id: meal.id)),
              ),
              child: Text("View Full Recipe"),
            ),
          ],
        ),
      ),
    );
  }
}
