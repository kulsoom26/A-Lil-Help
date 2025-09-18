import 'dart:convert';
import 'dart:developer';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../utils/const.dart';

class GoalsService {
  final GetStorage box = GetStorage();
  final String baseUrl = "$server_url/user";

  Future<List<String>> fetchCompletedGoals() async {
    final authToken = box.read<String?>('authToken');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/goals'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
      );

      if (response.statusCode == 200) {
        final decodedResponse = jsonDecode(response.body);
        final List<dynamic> goals = decodedResponse['data']['goals'];
        final completedGoalIds =
            goals.map<String>((goal) => goal['_id'] as String).toList();

        return completedGoalIds;
      } else {
        // showCustomSnackbar("Error", "Failed to fetch goals: ${response.body}");
        return [];
      }
    } catch (e) {
      log("Error fetching goals: $e");
      // showCustomSnackbar("Error", "An unexpected error occurred");
      return [];
    }
  }

  Future<RxList<Map<String, dynamic>>> fetchGoals() async {
    final authToken = box.read<String?>('authToken');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/goals'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
      );

      if (response.statusCode == 200) {
        final decodedResponse = jsonDecode(response.body);
        final List<dynamic> goals = decodedResponse['data']['goals'];
        RxList<Map<String, dynamic>> goalsList = goals
            .map<Map<String, dynamic>>((goal) => {
                  'id': goal['_id'],
                  'goal': goal['goal'],
                  'isCompleted': RxBool(goal['isCompleted']),
                })
            .toList()
            .obs;
        log(goalsList.toString());
        return goalsList;
      } else {
        log('"Failed to fetch goals: ${response.body}');
        // showCustomSnackbar("Error", "Failed to fetch goals: ${response.body}");
        return <Map<String, dynamic>>[].obs;
      }
    } catch (e) {
      log("Error fetching goals: $e");
      // showCustomSnackbar("Error", "An unexpected error occurred");
      return <Map<String, dynamic>>[].obs;
    }
  }

  Future<Map<String, dynamic>?> addGoal(String goalTitle) async {
    final authToken = box.read<String?>('authToken');
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/goals/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
        body: jsonEncode({'goal': goalTitle}),
      );

      if (response.statusCode == 201) {
        final decodedResponse = jsonDecode(response.body);
        final newGoal = decodedResponse['data']['goal'];
        // showCustomSnackbar("Success", "Goal added successfully.",
        //     backgroundColor: kSecondaryColor);
        return {
          'id': newGoal['_id'],
          'goal': newGoal['goal'],
          'isCompleted': RxBool(false),
        };
      } else {
        // showCustomSnackbar("Error", "Failed to add goal: ${response.body}");
        log("Failed to add goal: ${response.body}");
        return null;
      }
    } catch (e) {
      log("Error adding goal: $e");
      // showCustomSnackbar("Error", "An unexpected error occurred");
      return null;
    }
  }

  Future<bool> updateGoalStatus(String goalId, bool status) async {
    final authToken = box.read<String?>('authToken');
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/goals/$goalId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
        body: jsonEncode({'status': status}),
      );

      if (response.statusCode == 200) {
        log("Goal updated successfully: ${response.body}");
        // showCustomSnackbar("Success", "Goal updated successfully",
        //     backgroundColor: kSecondaryColor);
        return true;
      } else {
        log("Failed to update goal: ${response.body}");
        // showCustomSnackbar("Error", "Failed to update goal: ${response.body}");
        return false;
      }
    } catch (e) {
      log("Error updating goal: $e");
      // showCustomSnackbar("Error", "An unexpected error occurred");
      return false;
    }
  }

  Future<bool> deleteGoal(String goalId) async {
    final authToken = box.read<String?>('authToken');
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/goals/$goalId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
      );

      if (response.statusCode == 200) {
        log("Goal deleted successfully: ${response.body}");
        // showCustomSnackbar("Success", "Goal deleted successfully",
        //     backgroundColor: kSecondaryColor);
        return true;
      } else {
        log("Failed to delete goal: ${response.body}");
        // showCustomSnackbar("Error", "Failed to delete goal: ${response.body}");
        return false;
      }
    } catch (e) {
      log("Error deleting goal: $e");
      // showCustomSnackbar("Error", "An unexpected error occurred");
      return false;
    }
  }
}
