import 'package:flutter/material.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String id;

  const MealDetailScreen({super.key, required this.id});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  var meal;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future load() async {
    meal = await MealApi.fetchMealDetail(widget.id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.thumb),
            SizedBox(height: 16),
            Text(meal.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text(meal.instructions),
            SizedBox(height: 16),
            Text("Ingredients", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...meal.ingredients.map<Widget>((i) =>
                Text("${i['ingredient']} – ${i['measure']}")),
            SizedBox(height: 16),
            if (meal.youtube.isNotEmpty)
              Text("YouTube: ${meal.youtube}", style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}
