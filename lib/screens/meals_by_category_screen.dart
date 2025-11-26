import 'package:flutter/material.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealsByCategoryScreen extends StatefulWidget {
  final String category;

  const MealsByCategoryScreen({super.key, required this.category});

  @override
  State<MealsByCategoryScreen> createState() => _MealsByCategoryScreenState();
}

class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  List meals = [];
  String search = "";

  @override
  void initState() {
    super.initState();
    load();
  }

  Future load() async {
    meals = await MealApi.fetchMealsByCategory(widget.category);
    setState(() {});
  }

  Future searchMeals() async {
    if (search.isEmpty) {
      load();
      return;
    }

    final results = await MealApi.searchMeals(search);
    meals = results.where((m) => m.name.contains(widget.category)).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              onChanged: (v) => search = v,
              onSubmitted: (_) => searchMeals(),
              decoration: InputDecoration(labelText: "Search meals"),
            ),
          ),
          Expanded(
            child: meals.isEmpty
                ? Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: EdgeInsets.all(8),
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4, childAspectRatio: 1.6),
                    itemCount: meals.length,
                    itemBuilder: (_, i) {
                      final m = meals[i];
                      return MealCard(
                        meal: m,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => MealDetailScreen(id: m.id)),
                        ),
                      );
                    }),
          )
        ],
      ),
    );
  }
}
