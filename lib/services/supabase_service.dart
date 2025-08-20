import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/constants/app_constants.dart';

class SupabaseService {
  static SupabaseService? _instance;
  static SupabaseService get instance => _instance ??= SupabaseService._();
  
  SupabaseService._();

  SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
  }

  // Métodos para perguntas
  Future<List<Map<String, dynamic>>> getAllQuestions() async {
    final response = await client
        .from('questions')
        .select('*')
        .order('created_at', ascending: false);
    
    return List<Map<String, dynamic>>.from(response);
  }

  Future<List<Map<String, dynamic>>> getQuestionsByCategory(String category) async {
    final response = await client
        .from('questions')
        .select('*')
        .eq('category', category)
        .order('created_at', ascending: false);
    
    return List<Map<String, dynamic>>.from(response);
  }

  Future<Map<String, dynamic>> addQuestion(Map<String, dynamic> question) async {
    final response = await client
        .from('questions')
        .insert(question)
        .select()
        .single();
    
    return response;
  }

  Future<Map<String, dynamic>> updateQuestion(Map<String, dynamic> question) async {
    final response = await client
        .from('questions')
        .update(question)
        .eq('id', question['id'])
        .select()
        .single();
    
    return response;
  }

  Future<void> deleteQuestion(String id) async {
    await client
        .from('questions')
        .delete()
        .eq('id', id);
  }

  Future<void> deleteQuestionsByCategory(String category) async {
    await client
        .from('questions')
        .delete()
        .eq('category', category);
  }

  Future<List<String>> getCategories() async {
    final response = await client
        .from('questions')
        .select('category')
        .order('category');
    
    final categories = <String>{};
    for (final row in response) {
      if (row['category'] != null) {
        categories.add(row['category'].toString());
      }
    }
    
    return categories.toList();
  }
}

