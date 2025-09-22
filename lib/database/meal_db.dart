import 'package:healthquest/auth/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MealDatabase {
  final table = Supabase.instance.client.from('meals');
  final authService = AuthService();

  // CREATE
  Future<void> addMeal(String mealType, int calories) async {
    final uid = authService.getCurrentUserUid();
    await table.insert({
      'meal_type': mealType,
      'calories': calories,
      'uid': uid,
    });
  }

  // UPDATE
  Future<void> updateMeal(int id, int calories) async {
    await table.update({'calories': calories}).eq('id', id);
  }

  // DELETE
  Future<void> deleteMeal(int id) async {
    await table.delete().eq('id', id);
  }
}
  
