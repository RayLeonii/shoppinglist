import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meals_app/data/dummy_data.dart';
import 'package:meals_app/screens/meal_details.dart';

class RecentlyViewedScreen extends StatefulWidget {
  const RecentlyViewedScreen({super.key});

  @override
  State<RecentlyViewedScreen> createState() => _RecentlyViewedScreenState();
}

class _RecentlyViewedScreenState extends State<RecentlyViewedScreen> {
  List<String> _recentlyViewedIds = [];

  @override
  void initState() {
    super.initState();
    _loadRecentlyViewed();
  }

  void _loadRecentlyViewed() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _recentlyViewedIds = prefs.getStringList('recently_viewed') ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    final meals = _recentlyViewedIds
        .map((id) => dummyMeals.firstWhere((meal) => meal.id == id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Recently Viewed')),
      body: ListView.builder(
        itemCount: meals.length,
        itemBuilder: (ctx, i) => ListTile(
          title: Text(meals[i].title),
          leading: Image.network(meals[i].imageUrl, width: 50, fit: BoxFit.cover),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => MealDetailsScreen(meal: meals[i]),
            )).then((_) {
              _loadRecentlyViewed(); 
            });
          },
        ),
      ),
    );
  }
}
